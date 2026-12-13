import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../generated/l10n.dart';
import '../../../models/item.dart';
import '../../../providers/contact_provider.dart';
import '../../../providers/settings_provider.dart';
import '../../colors.dart';
import '../../common/elder_page_scaffold.dart';
import '../../common/info_action_widget.dart';
import '../../common/loading_widget.dart';
import '../../theme.dart';
import '../home_page/fav_grid_view.dart';
import '../onboarding/onboarding_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final settings = context.watch<SettingsProvider>();
    final contact = settings.emergencyContact;
    final subtle = Theme.of(context).colorScheme.onSurfaceVariant;

    return ElderPageScaffold(
      title: s.settingsTitle,
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          _Header(s.settingsEmergencyContact),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: const Icon(
                Icons.emergency_rounded,
                color: sosRed,
                size: 48,
              ),
              title: Text(
                contact?.name ?? s.settingsNoEmergencyContact,
                style: TextStyles.favTitle,
              ),
              subtitle: Text(
                contact?.number ?? s.settingsEmergencyContactHint,
                style: TextStyles.favSubtitle.copyWith(color: subtle),
              ),
              trailing: const Icon(Icons.edit, size: 32),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EmergencyContactPicker(),
                ),
              ),
            ),
          ),
          if (contact != null)
            TextButton.icon(
              onPressed: () => settings.setEmergencyContact(null),
              icon: const Icon(Icons.delete_outline),
              label: Text(
                s.settingsRemoveEmergencyContact,
                style: const TextStyle(fontSize: 20),
              ),
            ),
          const SizedBox(height: 16),
          _Header(s.settingsFavLayout),
          Card(
            child: RadioGroup<FavLayout>(
              groupValue: settings.favLayout,
              onChanged: (layout) {
                if (layout != null) settings.setFavLayout(layout);
              },
              child: Column(
                children: [
                  RadioListTile<FavLayout>(
                    value: FavLayout.list,
                    secondary: const Icon(Icons.view_list, size: 40),
                    title: Text(
                      s.settingsLayoutList,
                      style: TextStyles.favTitle,
                    ),
                    subtitle: Text(
                      s.settingsLayoutListHint,
                      style: TextStyles.favSubtitle.copyWith(color: subtle),
                    ),
                  ),
                  RadioListTile<FavLayout>(
                    value: FavLayout.grid,
                    secondary: const Icon(Icons.grid_view, size: 40),
                    title: Text(
                      s.settingsLayoutGrid,
                      style: TextStyles.favTitle,
                    ),
                    subtitle: Text(
                      s.settingsLayoutGridHint,
                      style: TextStyles.favSubtitle.copyWith(color: subtle),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Icon(
                Icons.auto_awesome_rounded,
                size: 44,
                color: Theme.of(context).colorScheme.primary,
              ),
              title: Text(s.settingsRunOnboarding, style: TextStyles.favTitle),
              subtitle: Text(
                s.settingsRunOnboardingHint,
                style: TextStyles.favSubtitle.copyWith(color: subtle),
              ),
              trailing: const Icon(Icons.chevron_right_rounded, size: 36),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OnboardingPage()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }
}

/// Lists the phone's contacts so one can be chosen for the SOS button.
class EmergencyContactPicker extends StatelessWidget {
  const EmergencyContactPicker({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final contacts = context.watch<ContactProvider>();

    Future<void> choose(Item contact) async {
      await context.read<SettingsProvider>().setEmergencyContact(
        EmergencyContact(contact.name, contact.id),
      );
      // Calling straight away needs the phone permission.
      if (contacts.isPhonePermissionChecked &&
          !contacts.isPhonePermissionGranted) {
        await contacts.requestPhonePermission();
      }
      if (context.mounted) Navigator.pop(context);
    }

    Widget body;
    if (!contacts.isContactsPermissionChecked) {
      body = const Column(children: [LoadingWidget()]);
    } else if (!contacts.isContactsPermissionGranted) {
      body = InfoActionWidget(
        s.msgNoContactsPermission,
        s.btnGrantPermission,
        Icons.contacts,
        contacts.requestContactsPermission,
      );
    } else if (!contacts.isContactListLoaded) {
      body = const Column(children: [LoadingWidget()]);
    } else {
      final all = contacts.allContacts;
      body = ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 6),
        itemCount: all.length,
        separatorBuilder: (_, __) =>
            const Divider(thickness: Values.dividerThickness),
        itemBuilder: (_, index) {
          final contact = all[index];
          return ListTile(
            leading: ItemIcon(contact, size: 52, isContact: true),
            title: Text(contact.name, style: TextStyles.favTitle),
            subtitle: Text(contact.id, style: TextStyles.favSubtitle),
            onTap: () => choose(contact),
          );
        },
      );
    }

    return ElderPageScaffold(
      title: s.settingsChooseEmergencyContact,
      body: body,
    );
  }
}
