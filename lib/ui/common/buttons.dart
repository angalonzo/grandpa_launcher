import 'package:flutter/material.dart';
import '../../constants/custom_functions.dart';

/// A big pill button with an arrow, used to move forward.
class FatButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidFunction onClickAction;

  const FatButton(this.label, this.icon, this.onClickAction, {super.key});
  const FatButton.next(this.label, this.onClickAction, {super.key})
    : icon = Icons.arrow_forward_rounded;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onClickAction,
      iconAlignment: IconAlignment.end,
      icon: Icon(icon),
      label: Text(label),
    );
  }
}

/// The wide button at the bottom of a screen ("All apps", "Back").
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidFunction onClickAction;
  final IconData? icon;

  const PrimaryButton(this.label, this.onClickAction, {this.icon, super.key});

  @override
  Widget build(BuildContext context) {
    final button = icon == null
        ? FilledButton.tonal(onPressed: onClickAction, child: Text(label))
        : FilledButton.tonalIcon(
            onPressed: onClickAction,
            icon: Icon(icon),
            label: Text(label),
          );
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: SizedBox(width: double.infinity, child: button),
    );
  }
}
