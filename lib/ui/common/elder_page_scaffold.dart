import 'package:flutter/material.dart';
import '../../../generated/l10n.dart';
import 'buttons.dart';

class ElderPageScaffold extends StatelessWidget {
  /// A screen with a large title and a large back button at the bottom.
  const ElderPageScaffold({
    required this.title,
    required this.body,
    this.floatingActionButton,
    super.key,
  });

  final Widget body;
  final String title;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
              child: Text(
                title,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ),
            Expanded(child: body),
            PrimaryButton(
              S.of(context).btnBackToHome,
              () => Navigator.pop(context),
              icon: Icons.arrow_back_rounded,
            ),
          ],
        ),
      ),
      floatingActionButton: floatingActionButton,
    );
  }
}
