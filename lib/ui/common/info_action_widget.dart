import 'package:flutter/material.dart';
import '../../constants/custom_functions.dart';
import '../theme.dart';

/// A short message with one big button, e.g. "Add favourites".
class InfoActionWidget extends StatelessWidget {
  final String message;
  final String buttonLabel;
  final IconData buttonIcon;
  final VoidFunction buttonOnClickAction;

  const InfoActionWidget(
    this.message,
    this.buttonLabel,
    this.buttonIcon,
    this.buttonOnClickAction, {
    super.key,
  });

  const InfoActionWidget.add({
    required this.message,
    required this.buttonLabel,
    required this.buttonOnClickAction,
    super.key,
  }) : buttonIcon = Icons.add_rounded;

  const InfoActionWidget.close({
    required this.message,
    required this.buttonLabel,
    required this.buttonOnClickAction,
    super.key,
  }) : buttonIcon = Icons.close_rounded;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: scheme.secondaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                buttonIcon,
                size: 56,
                color: scheme.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              message,
              style: TextStyles.infoMessage,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: buttonOnClickAction,
              icon: Icon(buttonIcon),
              label: Text(buttonLabel, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}
