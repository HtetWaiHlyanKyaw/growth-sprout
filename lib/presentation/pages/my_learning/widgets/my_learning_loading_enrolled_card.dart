import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/app_spacings.dart';

class MyLearningLoadingEnrolledCard extends StatelessWidget {
  const MyLearningLoadingEnrolledCard({super.key});

  @override
  Widget build(BuildContext context) {
    final backgroundColor = Theme.of(
      context,
    ).colorScheme.secondary.withAlpha((0.1 * 255).toInt());

    final highlightColor = Theme.of(
      context,
    ).colorScheme.inversePrimary.withAlpha((0.1 * 255).toInt());
    return Skeletonizer(
      enabled: true,
      effect: ShimmerEffect(
        baseColor: backgroundColor,
        highlightColor: highlightColor,
      ),
      child: Container(
        padding: EdgeInsets.all(AppSpacings.md),
        color: backgroundColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Container(width: 100, height: 100, color: backgroundColor),
                SizedBox(width: AppSpacings.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 20, width: 120, color: backgroundColor),
                      SizedBox(height: AppSpacings.sm),
                      Container(height: 20, width: 40, color: backgroundColor),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacings.sm),
            Container(
              height: 20,
              color: backgroundColor,
              width: double.infinity,
            ),
            SizedBox(height: AppSpacings.sm),
            Container(height: 20, color: backgroundColor, width: 60),
          ],
        ),
      ),
    );
  }
}
