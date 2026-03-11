import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class RoundedBorderNoNetworkImage extends StatelessWidget {
  final double height;
  final double? width;
  const RoundedBorderNoNetworkImage({
    required this.height,
    this.width,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondary.withAlpha(64),
        borderRadius: BorderRadius.circular(12),
      ),
      width: width,
      height: height,
      child: Icon(
        Iconsax.image,
        size: height / 3,
        color: Theme.of(context).colorScheme.secondary,
      ),
    );
  }
}
