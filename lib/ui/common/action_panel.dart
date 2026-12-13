import 'package:flutter/material.dart';

/// A highlighted card above the favourites, e.g. "Make this the home app".
/// It can be folded away by tapping its heading.
class ActionPanel extends StatefulWidget {
  const ActionPanel({super.key, required this.heading, required this.body});

  final String heading;
  final Widget body;

  @override
  State<ActionPanel> createState() => _ActionPanelState();
}

class _ActionPanelState extends State<ActionPanel> {
  bool active = true;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Card(
        color: scheme.primaryContainer,
        child: AnimatedSize(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  widget.heading,
                  style: text.titleLarge?.copyWith(
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                trailing: Icon(
                  active
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  color: scheme.onPrimaryContainer,
                  size: 32,
                ),
                onTap: () => setState(() => active = !active),
              ),
              if (active)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: widget.body,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
