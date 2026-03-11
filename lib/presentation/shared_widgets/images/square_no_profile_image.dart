import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class SquareNoProfileImage extends StatelessWidget {
  final double size;
  const SquareNoProfileImage({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    final double iconSize = size / 2;
    return Container(
      color: Theme.of(context).colorScheme.secondary.withAlpha(64),
      width: size,
      height: size,
      child: Icon(
        Iconsax.user,
        size: iconSize,
        color: Theme.of(context).colorScheme.secondary,
      ),
    );
  }
}
