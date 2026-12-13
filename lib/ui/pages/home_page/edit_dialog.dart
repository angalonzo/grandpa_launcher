import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../constants/edit_mode.dart';
import '../../../constants/route_names.dart';
import '../../../generated/l10n.dart';
import '../../../providers/app_provider.dart';
import '../../../providers/contact_provider.dart';

/// Menu to add, remove or reorder favourites and to open settings.
// ignore: non_constant_identifier_names
Future EditDialog(BuildContext context, EditMode editMode) {
  final s = S.of(context);
  final isApps = editMode == EditMode.apps;

  return showModalBottomSheet(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      Widget action(IconData icon, String label, VoidCallback onTap) {
        final scheme = Theme.of(sheetContext).colorScheme;
        return ListTile(
          leading: CircleAvatar(
            radius: 28,
            backgroundColor: scheme.secondaryContainer,
            foregroundColor: scheme.onSecondaryContainer,
            child: Icon(icon, size: 30),
          ),
          title: Text(label),
          onTap: () {
            Navigator.pop(sheetContext);
            onTap();
          },
        );
      }

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Text(
                  s.dlgEditTitle,
                  style: Theme.of(sheetContext).textTheme.headlineSmall,
                ),
              ),
              action(
                Icons.add_circle_outline_rounded,
                isApps ? s.dlgAppsAddRemove : s.dlgContactsAddRemove,
                () => Navigator.pushNamed(
                  context,
                  editPageRoute,
                  arguments: editMode,
                ),
              ),
              action(
                Icons.swap_vert_rounded,
                isApps ? s.dlgAppsReorder : s.dlgContactsReorder,
                () => Navigator.pushNamed(
                  context,
                  reorderPageRoute,
                  arguments: editMode,
                ),
              ),
              action(
                Icons.refresh_rounded,
                isApps ? s.dlgAppsReload : s.dlgContactsReload,
                () => isApps
                    ? context.read<AppProvider>().reloadLists()
                    : context.read<ContactProvider>().reloadLists(),
              ),
              action(
                Icons.settings_rounded,
                s.dlgSettings,
                () => Navigator.pushNamed(context, settingsPageRoute),
              ),
            ],
          ),
        ),
      );
    },
  );
}
