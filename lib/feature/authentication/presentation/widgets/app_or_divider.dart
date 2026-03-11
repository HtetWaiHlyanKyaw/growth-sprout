import 'package:flutter/material.dart';

class AppOrDivider extends StatelessWidget {
  const AppOrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(color: Theme.of(context).colorScheme.secondary),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),

          child: Text(
            'or',
            style: TextStyle(color: Theme.of(context).colorScheme.secondary),
          ),
        ),
        Expanded(
          child: Divider(color: Theme.of(context).colorScheme.secondary),
        ),
      ],
    );
  }
}
