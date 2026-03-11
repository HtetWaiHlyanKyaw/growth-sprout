import 'package:flutter/material.dart';

class HomeCategoryButton extends StatelessWidget {
  final String title;
  final void Function() onPressed;
  final bool isPressed;

  const HomeCategoryButton({
    super.key,
    required this.title,
    required this.onPressed,
    required this.isPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        side: BorderSide(
          color: isPressed
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.inversePrimary,
        ),
        backgroundColor: isPressed
            ? Theme.of(
                context,
              ).colorScheme.primary.withAlpha((0.2 * 255).toInt())
            : Theme.of(
                context,
              ).colorScheme.inversePrimary.withAlpha((0 * 255).toInt()),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: isPressed
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.inversePrimary,
        ),
      ),
    );
  }
}
