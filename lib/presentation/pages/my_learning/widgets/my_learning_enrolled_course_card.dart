import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/course.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/enrolled_course.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/lesson/cubits/lesson_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/lesson/lesson_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/my_learning/my_learning_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/images/rounded_border_network_image.dart';

import '../../../../core/constants/app_spacings.dart';

class MyLearningCourseCard extends StatelessWidget {
  final EnrolledCourse course;

  const MyLearningCourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => LessonPage(course: course)),
        );
      },
      child: Padding(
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
                      imageUrl: course.posterUrl,
                      height: 100,
                      width: 100,
                    ),
                  ),
                  SizedBox(width: AppSpacings.md),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.title,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      SizedBox(height: AppSpacings.sm),

                      Text(
                        course.instructorName,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: AppSpacings.md),
              LinearProgressIndicator(
                borderRadius: BorderRadius.circular(12),
                value: course.progress,
                backgroundColor: Theme.of(context).colorScheme.secondary,
                valueColor: AlwaysStoppedAnimation(AppColors.purpleAccent),
                minHeight: 6,
              ),
              SizedBox(height: AppSpacings.md),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${(course.progress * 100).toInt()}% Complete',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
