import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/course.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/images/rounded_border_network_image.dart';
import '../../../../core/constants/app_spacings.dart';

class CartCourseCard extends StatelessWidget {
  final Function() remove;
  final Course course;

  const CartCourseCard({super.key, required this.course, required this.remove});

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
                    Text(
                      course.instructorName,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    SizedBox(height: AppSpacings.lg),
                    Text(
                      course.price != null ? '\$ ${course.price}' : 'Free',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    SizedBox(height: AppSpacings.lg),
                  ],
                ),
              ],
            ),

            Align(
              alignment: Alignment.centerRight,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: remove,
                    child: Text(
                      'Remove',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.inverseSurface,
                      ),
                    ),
                  ),

                  SizedBox(width: AppSpacings.md),
                  FilledButton(
                    onPressed: () {},
                    child: Text(
                      course.price == null ? 'Enroll Now' : 'Buy Now',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
