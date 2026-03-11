import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class SaveButton extends StatelessWidget {
  const SaveButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {},
      style: IconButton.styleFrom(
        backgroundColor: Theme.of(
          context,
        ).colorScheme.surface.withAlpha((0.5 * 255).toInt()),
      ),
      icon: Icon(Iconsax.save_2),
    );
  }
}
