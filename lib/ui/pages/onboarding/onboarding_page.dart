import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../generated/l10n.dart';
import '../../../models/item.dart';
import '../../../providers/app_provider.dart';
import '../../../providers/contact_provider.dart';
import '../../../providers/settings_provider.dart';
import '../../../services/edit_service.dart';
import '../../colors.dart';
import '../../common/info_action_widget.dart';
import '../../common/loading_widget.dart';
import '../edit_page/multi_select_widget.dart';
import '../home_page/fav_grid_view.dart';
import '../settings_page/settings_page.dart';

enum _Step { welcome, homeApp, apps, contacts, sos, layout, done }

/// Welcome assistant shown the first time the launcher opens (and again
/// from Settings). It sets up favourite apps, favourite contacts, the SOS
/// contact and the layout, one simple question per screen.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  List<_Step> _steps = _Step.values;
  int _index = 0;
  EditService? _appsSelection;
  EditService? _contactsSelection;

  _Step get _step => _steps[_index];

  void _next() {
    if (_step == _Step.welcome) {
      // Only ask to become the home app when Android lets us.
      final canSetDefault = context.read<AppProvider>().canSetDefaultLauncher;
      _steps = [
        for (final step in _Step.values)
          if (step != _Step.homeApp || canSetDefault) step,
      ];
    }
    _saveStep();
    if (_index < _steps.length - 1) {
      setState(() => _index++);
    } else {
      _finish();
    }
  }

  void _back() {
    if (_index > 0) setState(() => _index--);
  }

  void _saveStep() {
    switch (_step) {
      case _Step.apps:
        final selection = _appsSelection;
        if (selection != null && selection.isListModified) {
          context.read<AppProvider>().saveFavApps(selection.getFavIds());
        }
      case _Step.contacts:
        final selection = _contactsSelection;
        if (selection != null && selection.isListModified) {
          context.read<ContactProvider>().saveFavContacts(
            selection.getFavIds(),
          );
        }
      default:
    }
  }

  void _finish() {
    _saveStep();
    context.read<SettingsProvider>().setOnboardingDone(true);
    // Opened again from Settings: go back there.
    if (Navigator.canPop(context)) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final isFirst = _index == 0;
    final isLast = _index == _steps.length - 1;
    // The welcome screen is not counted as a step.
    final stepCount = _steps.length - 1;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!isFirst)
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 12, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.obStep(_index, stepCount),
                              style: text.labelLarge?.copyWith(
                                color: scheme.primary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: TweenAnimationBuilder<double>(
                                tween: Tween(end: _index / stepCount),
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeOutCubic,
                                builder: (_, value, __) =>
                                    LinearProgressIndicator(
                                      value: value,
                                      minHeight: 10,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (!isLast)
                        TextButton(onPressed: _finish, child: Text(s.obSkip)),
                    ],
                  ),
                ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  switchInCurve: Curves.easeOutCubic,
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween(
                        begin: const Offset(0.06, 0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  child: KeyedSubtree(
                    key: ValueKey(_step),
                    child: _buildStep(context),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Row(
                  children: [
                    if (!isFirst) ...[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _back,
                          child: Text(s.obBack),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      flex: 2,
                      child: FilledButton.icon(
                        onPressed: isLast ? _finish : _next,
                        iconAlignment: IconAlignment.end,
                        icon: Icon(
                          isLast
                              ? Icons.check_rounded
                              : Icons.arrow_forward_rounded,
                        ),
                        label: Text(
                          isFirst
                              ? s.obStart
                              : isLast
                              ? s.obFinish
                              : s.obNext,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStep(BuildContext context) {
    final s = S.of(context);
    switch (_step) {
      case _Step.welcome:
        return _HeroStep(
          icon: Icons.waving_hand_rounded,
          title: s.obWelcomeTitle,
          body: s.obWelcomeBody,
        );
      case _Step.homeApp:
        final canSet = context.watch<AppProvider>().canSetDefaultLauncher;
        return _HeroStep(
          icon: canSet ? Icons.home_rounded : Icons.check_circle_rounded,
          title: s.obHomeAppTitle,
          body: canSet ? s.obHomeAppBody : s.obHomeAppDone,
          action: canSet
              ? FilledButton.tonalIcon(
                  onPressed: context.read<AppProvider>().setDefaultLauncher,
                  icon: const Icon(Icons.home_rounded),
                  label: Text(s.obHomeAppButton),
                )
              : null,
        );
      case _Step.apps:
        return _QuestionStep(
          title: s.obAppsTitle,
          body: s.obAppsBody,
          child: _buildAppsList(context),
        );
      case _Step.contacts:
        return _QuestionStep(
          title: s.obContactsTitle,
          body: s.obContactsBody,
          child: _buildContactsList(context),
        );
      case _Step.sos:
        return _QuestionStep(
          title: s.obSosTitle,
          body: s.obSosBody,
          child: const _SosChoice(),
        );
      case _Step.layout:
        return _QuestionStep(
          title: s.obLayoutTitle,
          body: s.obLayoutBody,
          child: const _LayoutChoice(),
        );
      case _Step.done:
        return _HeroStep(
          icon: Icons.celebration_rounded,
          title: s.obDoneTitle,
          body: s.obDoneBody,
        );
    }
  }

  Widget _buildAppsList(BuildContext context) {
    final apps = context.watch<AppProvider>();
    if (!apps.isAppListLoaded || !apps.isFavListLoaded) {
      return const Column(children: [LoadingWidget()]);
    }
    _appsSelection ??= EditService(
      favItems: apps.favApps,
      allItems: apps.allApps,
    );
    return ChangeNotifierProvider.value(
      value: _appsSelection!,
      child: Consumer<EditService>(
        builder: (_, selection, __) =>
            MultiSelectWidget(selection, showId: false),
      ),
    );
  }

  Widget _buildContactsList(BuildContext context) {
    final s = S.of(context);
    final contacts = context.watch<ContactProvider>();
    if (!contacts.isContactsPermissionChecked) {
      return const Column(children: [LoadingWidget()]);
    }
    if (!contacts.isContactsPermissionGranted) {
      return InfoActionWidget(
        s.msgNoContactsPermission,
        s.btnGrantPermission,
        Icons.contacts_rounded,
        contacts.requestContactsPermission,
      );
    }
    if (!contacts.isContactListLoaded || !contacts.isFavListLoaded) {
      return const Column(children: [LoadingWidget()]);
    }
    if (contacts.allContacts.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(s.msgNoData, textAlign: TextAlign.center),
        ),
      );
    }
    _contactsSelection ??= EditService(
      favItems: contacts.favContacts,
      allItems: contacts.allContacts,
    );
    return ChangeNotifierProvider.value(
      value: _contactsSelection!,
      child: Consumer<EditService>(
        builder: (_, selection, __) =>
            MultiSelectWidget(selection, showId: true),
      ),
    );
  }
}

/// A big icon with a title and a sentence, for the first and last screens.
class _HeroStep extends StatelessWidget {
  const _HeroStep({
    required this.icon,
    required this.title,
    required this.body,
    this.action,
  });

  final IconData icon;
  final String title;
  final String body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(56),
              ),
              child: Icon(icon, size: 88, color: scheme.onPrimaryContainer),
            ),
            const SizedBox(height: 32),
            Text(title, textAlign: TextAlign.center, style: text.displaySmall),
            const SizedBox(height: 16),
            Text(
              body,
              textAlign: TextAlign.center,
              style: text.titleLarge?.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w400,
                fontVariations: const [FontVariation.weight(400)],
              ),
            ),
            if (action != null) ...[const SizedBox(height: 32), action!],
          ],
        ),
      ),
    );
  }
}

/// A question with a list of answers under it.
class _QuestionStep extends StatelessWidget {
  const _QuestionStep({
    required this.title,
    required this.body,
    required this.child,
  });

  final String title;
  final String body;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 4),
          child: Text(title, style: text.headlineLarge),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
          child: Text(
            body,
            style: text.bodyLarge?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}

/// Pick the SOS contact among the favourite contacts, or anyone else.
class _SosChoice extends StatelessWidget {
  const _SosChoice();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final settings = context.watch<SettingsProvider>();
    final favs = context.watch<ContactProvider>().favContacts;
    final chosen = settings.emergencyContact;
    final scheme = Theme.of(context).colorScheme;

    final candidates = <Item>[
      ...favs,
      if (chosen != null && !favs.any((c) => c.id == chosen.number))
        Item(chosen.number, chosen.name, null),
    ];

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      children: [
        RadioGroup<String>(
          groupValue: chosen?.number,
          onChanged: (number) {
            final contact = candidates.firstWhere((c) => c.id == number);
            settings.setEmergencyContact(
              EmergencyContact(contact.name, contact.id),
            );
          },
          child: Column(
            children: [
              for (final contact in candidates)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: RadioListTile<String>(
                    value: contact.id,
                    tileColor: chosen?.number == contact.id
                        ? sosRed.withValues(alpha: 0.15)
                        : null,
                    secondary: ItemIcon(contact, size: 56, isContact: true),
                    title: Text(contact.name),
                    subtitle: Text(contact.id),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const EmergencyContactPicker()),
          ),
          icon: const Icon(Icons.person_search_rounded),
          label: Text(s.obSosOther),
        ),
        if (chosen == null)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              s.obSosLater,
              textAlign: TextAlign.center,
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
          ),
      ],
    );
  }
}

/// Two big cards: list or grid.
class _LayoutChoice extends StatelessWidget {
  const _LayoutChoice();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final settings = context.watch<SettingsProvider>();
    final scheme = Theme.of(context).colorScheme;

    Widget option(FavLayout layout, IconData icon, String title, String hint) {
      final selected = settings.favLayout == layout;
      return Card(
        color: selected ? scheme.primaryContainer : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
          side: BorderSide(
            color: selected ? scheme.primary : Colors.transparent,
            width: 3,
          ),
        ),
        child: InkWell(
          onTap: () => settings.setFavLayout(layout),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(icon, size: 64, color: scheme.primary),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      Text(
                        hint,
                        style: TextStyle(color: scheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                if (selected)
                  Icon(
                    Icons.check_circle_rounded,
                    size: 36,
                    color: scheme.primary,
                  ),
              ],
            ),
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        option(
          FavLayout.list,
          Icons.view_agenda_rounded,
          s.settingsLayoutList,
          s.settingsLayoutListHint,
        ),
        const SizedBox(height: 12),
        option(
          FavLayout.grid,
          Icons.grid_view_rounded,
          s.settingsLayoutGrid,
          s.settingsLayoutGridHint,
        ),
      ],
    );
  }
}
