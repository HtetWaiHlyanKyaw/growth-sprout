import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_font_sizes.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/course.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/enrolled_course.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/images/rounded_border_network_image.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacings.dart';

class MyLearningCompletedCourseCard extends StatelessWidget {
  final EnrolledCourse course;
  const MyLearningCompletedCourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacings.md),
      child: Container(
        padding: EdgeInsets.all(AppSpacings.md),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSpacings.sm),
          color: Theme.of(
            context,
          ).colorScheme.secondary.withAlpha((0.1 * 255).toInt()),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacings.xs),
                  child: RoundedBorderNetworkImage(
                    imageUrl: '',
                    height: 100,
                    width: 100,
                  ),
                ),
                SizedBox(width: AppSpacings.md),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.courseId,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    Text(
                      course.enrolledAt.toString(),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    SizedBox(height: AppSpacings.lg),
                  ],
                ),
              ],
            ),
            SizedBox(height: AppSpacings.md),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '100% Completed',
                style: TextStyle(
                  color: AppColors.greenText,
                  fontSize: Theme.of(context).textTheme.bodyMedium!.fontSize,
                ),
                // style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
