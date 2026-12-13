import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Expanded(
      child: Center(
        child: SizedBox(
          height: 72,
          width: 72,
          child: CircularProgressIndicator(strokeWidth: 6),
        ),
      ),
    );
  }
}
