import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class RoundedBorderImage extends StatelessWidget {
  final String imageUrl;
  final double height;
  const RoundedBorderImage({
    super.key,
    required this.imageUrl,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(imageUrl, height: height, fit: BoxFit.fitHeight),
    );
  }
}
