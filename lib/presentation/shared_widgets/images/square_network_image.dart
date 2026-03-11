import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/core/utils/logger/error_logger.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/images/square_no_profile_image.dart';

class SquareNetworkImage extends StatelessWidget {
  final String imageUrl;
  final double side;
  final Alignment alignment;
  const SquareNetworkImage({
    super.key,
    required this.imageUrl,
    required this.side,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final double fontSize = side / 14;

    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: side,
      height: side,
      alignment: alignment,
      fit: BoxFit.contain,

      placeholder: (context, url) => SquareNoProfileImage(size: side),
      errorWidget: (context, url, error) {
        ErrorLogger.logImageError(imageUrl: url, error: error);

        return Stack(
          children: [
            SquareNoProfileImage(size: side),
            Align(
              alignment: Alignment.center,
              child: SizedBox.expand(
                child: Center(
                  child: Text(
                    'Image error',
                    style: TextStyle(fontSize: fontSize),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
