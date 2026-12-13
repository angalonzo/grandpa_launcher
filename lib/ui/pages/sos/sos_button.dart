import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../constants/route_names.dart';
import '../../../generated/l10n.dart';
import '../../../providers/contact_provider.dart';
import '../../../providers/settings_provider.dart';
import '../../colors.dart';

/// Big red SOS button for the top of the home screen.
class SosButton extends StatelessWidget {
  const SosButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Semantics(
        button: true,
        label: S.of(context).sosTitle,
        child: Material(
          color: sosRed,
          shape: const StadiumBorder(),
          elevation: 3,
          child: InkWell(
            customBorder: const StadiumBorder(),
            onTap: () => showSosDialog(context),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.emergency_rounded,
                      color: Colors.white,
                      size: 26,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'SOS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        fontVariations: [FontVariation.weight(900)],
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Asks once before calling the emergency contact, so a pocket tap does not
/// start a call. When no contact was chosen yet, offers to choose one.
Future<void> showSosDialog(BuildContext context) {
  return showDialog(
    context: context,
    builder: (dialogContext) {
      final s = S.of(dialogContext);
      final contact = dialogContext.read<SettingsProvider>().emergencyContact;

      if (contact == null) {
        return AlertDialog(
          icon: const Icon(Icons.sos, color: sosRed, size: 64),
          title: Text(
            s.sosNoContactTitle,
            style: const TextStyle(fontSize: 28),
          ),
          content: Text(
            s.sosNoContactMessage,
            style: const TextStyle(fontSize: 22),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            _BigButton(
              label: s.sosChooseContact,
              icon: Icons.person_add,
              color: Theme.of(dialogContext).primaryColor,
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pushNamed(context, settingsPageRoute);
              },
            ),
            _BigButton(
              label: s.dlgCancel,
              icon: Icons.close,
              color: Theme.of(
                dialogContext,
              ).colorScheme.surfaceContainerHighest,
              foreground: Theme.of(dialogContext).colorScheme.onSurface,
              onPressed: () => Navigator.pop(dialogContext),
            ),
          ],
        );
      }

      return AlertDialog(
        icon: const Icon(Icons.sos, color: sosRed, size: 72),
        title: Text(
          s.sosTitle,
          textAlign: TextAlign.center,
          style: Theme.of(dialogContext).textTheme.headlineMedium,
        ),
        content: Text(
          s.sosMessage(contact.name),
          textAlign: TextAlign.center,
          style: Theme.of(dialogContext).textTheme.titleLarge,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          _BigButton(
            label: s.sosCall(contact.name),
            icon: Icons.call,
            color: Colors.green.shade700,
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<ContactProvider>().callPhoneNumber(contact.number);
            },
          ),
          _BigButton(
            label: s.dlgCancel,
            icon: Icons.close,
            color: Theme.of(dialogContext).colorScheme.surfaceContainerHighest,
            foreground: Theme.of(dialogContext).colorScheme.onSurface,
            onPressed: () => Navigator.pop(dialogContext),
          ),
        ],
      );
    },
  );
}

class _BigButton extends StatelessWidget {
  const _BigButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onPressed,
    this.foreground = Colors.white,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: color,
            foregroundColor: foreground,
          ),
          onPressed: onPressed,
          icon: Icon(icon),
          label: Text(label, textAlign: TextAlign.center),
        ),
      ),
    );
  }
}
