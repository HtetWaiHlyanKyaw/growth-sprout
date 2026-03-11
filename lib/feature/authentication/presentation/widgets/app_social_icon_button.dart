import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';

class AppSocialIconButton extends StatelessWidget {
  final String icon;
  final void Function() onPressed;
  final bool isLoading;
  const AppSocialIconButton({
    super.key,
    this.isLoading = false,
    required this.onPressed,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      disabledColor: Theme.of(context).colorScheme.inverseSurface,
      onPressed: isLoading ? null : onPressed,
      icon: Padding(
        padding: const EdgeInsets.all(AppSpacings.sm),
        child: Image.asset(icon, height: 36, width: 36),
      ),
      style: IconButton.styleFrom(
        side: BorderSide(
          color: Theme.of(context).colorScheme.secondary.withAlpha(128),
          width: 2,
        ),
        shape: const CircleBorder(),
      ),
    );
  }
}
