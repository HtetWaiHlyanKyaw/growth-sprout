import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/constants/app_spacings.dart';

class HomeCourseLoadingCard extends StatelessWidget {
  const HomeCourseLoadingCard({super.key});

  @override
  Widget build(BuildContext context) {
    final backgroundColor = Theme.of(
      context,
    ).colorScheme.secondary.withAlpha((0.1 * 255).toInt());

    final circleColor = Theme.of(
      context,
    ).colorScheme.secondary.withAlpha((0.05 * 255).toInt());

    final highlightColor = Theme.of(
      context,
    ).colorScheme.inversePrimary.withAlpha((0.1 * 255).toInt());

    return SizedBox(
      height: 300,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          ...List.generate(
            4,
            (_) => Padding(
              padding: const EdgeInsets.only(right: AppSpacings.lg),
              child: Skeletonizer(
                enabled: true,
                effect: ShimmerEffect(
                  baseColor: backgroundColor,
                  highlightColor: highlightColor,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 160,
                          width: 260,
                          color: backgroundColor,
                        ),
                        // Positioned(
                        //   top: 12,
                        //   left: 12,
                        //   child: CircleAvatar(backgroundColor: circleColor),
                        // ),
                      ],
                    ),

                    SizedBox(height: AppSpacings.sm),

                    Container(
                      width: 180,
                      height: 20,
                      color: backgroundColor,
                      margin: EdgeInsets.only(bottom: AppSpacings.sm),
                    ),

                    // const SizedBox(height: 12),
                    Container(
                      width: 80,
                      height: 20,
                      color: backgroundColor,
                      margin: EdgeInsets.only(bottom: AppSpacings.sm),
                    ),
                    Container(
                      width: 220,
                      height: 20,
                      color: backgroundColor,
                      margin: EdgeInsets.only(bottom: AppSpacings.sm),
                    ),
                    Container(width: 100, height: 20, color: backgroundColor),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
