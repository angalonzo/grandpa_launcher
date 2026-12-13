import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../generated/l10n.dart';
import '../../../providers/contact_provider.dart';
import '../../../models/item.dart';
import 'fav_grid_view.dart';

/// Shows the contact big and asks before calling.
// ignore: non_constant_identifier_names
Future CallDialog(BuildContext context, Item contact) {
  return showModalBottomSheet(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      final text = Theme.of(sheetContext).textTheme;
      final scheme = Theme.of(sheetContext).colorScheme;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(child: ItemIcon(contact, size: 120, isContact: true)),
              const SizedBox(height: 16),
              Text(
                contact.name,
                textAlign: TextAlign.center,
                style: text.headlineMedium,
              ),
              Text(
                contact.id,
                textAlign: TextAlign.center,
                style: text.titleMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.pop(sheetContext);
                  context.read<ContactProvider>().callPhoneNumber(contact.id);
                },
                icon: const Icon(Icons.call_rounded),
                label: Text(S.of(sheetContext).dlgCall),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => Navigator.pop(sheetContext),
                child: Text(S.of(sheetContext).dlgCancel),
              ),
            ],
          ),
        ),
      );
    },
  );
}
