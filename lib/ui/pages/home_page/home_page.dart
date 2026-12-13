import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../constants/edit_mode.dart';
import '../../../generated/l10n.dart';
import '../../../providers/date_time_provider.dart';
import '../../../ui/pages/home_page/apps_tab.dart';
import '../../../ui/pages/home_page/contacts_tab.dart';
import '../../../ui/pages/home_page/edit_dialog.dart';
import '../sos/sos_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    void openEditDialog() {
      final tabIndex = DefaultTabController.of(context).index;
      EditDialog(context, tabIndex == 0 ? EditMode.apps : EditMode.contacts);
    }

    return PopScope(
      canPop: false,
      child: ChangeNotifierProvider(
        create: (_) => DateTimeProvider(),
        child: Scaffold(
          body: SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                  child: Row(
                    children: [
                      const SizedBox(
                        width: 120,
                        height: 64,
                        child: SosButton(),
                      ),
                      const Spacer(),
                      IconButton.filledTonal(
                        tooltip: S.of(context).dlgEditTitle,
                        icon: const Icon(Icons.tune_rounded),
                        onPressed: openEditDialog,
                      ),
                    ],
                  ),
                ),
                const _ClockHeader(),
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 4, 16, 12),
                  child: _HomeTabs(),
                ),
                const Expanded(
                  child: TabBarView(
                    children: <Widget>[AppsTab(), ContactsTab()],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Big time and date, like a lock screen.
class _ClockHeader extends StatelessWidget {
  const _ClockHeader();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Consumer<DateTimeProvider>(
      builder: (_, dateTime, __) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 4, 24, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                dateTime.time,
                maxLines: 1,
                style: text.displayLarge?.copyWith(color: scheme.primary),
              ),
            ),
            Text(
              _capitalize(dateTime.date),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.titleLarge?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }

  static String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

/// Apps / Contacts switch drawn as a rounded pill.
class _HomeTabs extends StatelessWidget {
  const _HomeTabs();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    Tab tab(IconData icon, String label) => Tab(
      height: 64,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 28),
          const SizedBox(width: 10),
          Flexible(
            child: Text(label, maxLines: 1, overflow: TextOverflow.fade),
          ),
        ],
      ),
    );

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(40),
      ),
      child: TabBar(
        dividerHeight: 0,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: scheme.primary,
          borderRadius: BorderRadius.circular(34),
        ),
        labelColor: scheme.onPrimary,
        unselectedLabelColor: scheme.onSurfaceVariant,
        labelStyle: text.titleMedium,
        unselectedLabelStyle: text.titleMedium,
        splashBorderRadius: BorderRadius.circular(34),
        tabs: [
          tab(Icons.apps_rounded, S.of(context).Apps),
          tab(Icons.people_alt_rounded, S.of(context).Contacts),
        ],
      ),
    );
  }
}
