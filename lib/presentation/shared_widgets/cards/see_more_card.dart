import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_font_sizes.dart';

class SeeMoreCard extends StatelessWidget {
  final void Function() onPressed;
  final String title;
  const SeeMoreCard({
    super.key,
    required this.onPressed,
    this.title = 'See More',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(
          context,
        ).colorScheme.secondary.withAlpha((0.2 * 255).toInt()),
      ),
      width: 200,
      child: Center(
        child: TextButton(
          onPressed: onPressed,
          child: Text(
            title,
            style: TextStyle(
              decoration: TextDecoration.underline,
              decorationColor: Theme.of(context).colorScheme.inversePrimary,
              color: Theme.of(context).colorScheme.inversePrimary,
              fontSize: AppFontSizes.bodyMedium,
            ),
          ),
        ),
      ),
    );
  }
}
