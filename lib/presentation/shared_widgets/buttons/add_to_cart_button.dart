import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class AddToCartButton extends StatelessWidget {
  final Function()? onPressed;
  final IconData? icon;
  const AddToCartButton({super.key, this.onPressed, this.icon});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      style: IconButton.styleFrom(
        backgroundColor: Theme.of(
          context,
        ).colorScheme.surface.withAlpha((0.5 * 255).toInt()),
      ),

      icon: Icon(
        icon ?? Iconsax.bag_2,
        color: icon != null ? Theme.of(context).colorScheme.primary : null,
      ),
    );
  }
}
