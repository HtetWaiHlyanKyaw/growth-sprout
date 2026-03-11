import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/course.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/save_button.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/images/rounded_border_network_image.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacings.dart';
import '../../../../service_locator.dart';
import '../../course_detail/course_detail_page.dart';

class HomeCourseCard extends StatelessWidget {
  final Course course;
  const HomeCourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CourseDetailPage(course: course)),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 160,
                  width: 260,
                  child: RoundedBorderNetworkImage(
                    imageUrl: course.posterUrl,
                    height: 200,
                    width: 260,
                  ),
                ),

                // Positioned(left: 8, top: 8, child: SaveButton()),
              ],
            ),
            SizedBox(height: AppSpacings.sm),
            Text(
              course.title,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            Text(
              course.instructorName,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: AppSpacings.sm),

            Row(
              children: [
                ...List.generate(
                  course.rating.toInt(),
                  (_) => Icon(Icons.star, color: AppColors.purpleAccent),
                ),
                ...List.generate(
                  5 - course.rating.toInt(),
                  (_) => Icon(Icons.star_border, color: AppColors.purpleAccent),
                ),
                Text('(${course.reviews.length} Reviews)'),
              ],
            ),
            Text(
              course.price != null ? '\$ ${course.price}' : 'Free',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
