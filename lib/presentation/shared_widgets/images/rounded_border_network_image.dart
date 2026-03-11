import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/core/utils/logger/error_logger.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/images/rounded_border_no_network_image.dart';

class RoundedBorderNetworkImage extends StatelessWidget {
  final String imageUrl;
  final double height;
  final double? width;
  const RoundedBorderNetworkImage({
    super.key,
    required this.imageUrl,
    required this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        height: height,
        width: width,
        fit: BoxFit.fitHeight,
        placeholder: (context, url) =>
            // Center(child: CircularProgressIndicator()),
            RoundedBorderNoNetworkImage(height: height),
        errorWidget: (context, url, error) {
          ErrorLogger.logImageError(imageUrl: url, error: error);
          return Stack(
            children: [
              RoundedBorderNoNetworkImage(height: height, width: width),
              Align(
                alignment: Alignment.center,
                child: SizedBox.expand(
                  child: Center(
                    child: Text(
                      'Image error',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
