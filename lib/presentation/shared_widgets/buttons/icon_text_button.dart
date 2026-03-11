import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class IconTextButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final void Function() onPressed;
  const IconTextButton({
    super.key,
    required this.icon,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: Theme.of(
          context,
        ).colorScheme.secondary.withAlpha((0.2 * 255).toInt()),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      label: Text(
        title,
        style: TextStyle(color: Theme.of(context).colorScheme.inverseSurface),
      ),
      icon: Icon(icon, color: Theme.of(context).colorScheme.primary),
    );
  }
}
