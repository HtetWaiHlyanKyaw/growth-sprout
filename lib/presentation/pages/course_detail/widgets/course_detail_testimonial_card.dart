import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacings.dart';

class CourseDetailTestimonialCard extends StatelessWidget {
  final String image;
  final String name;
  final String comment;
  final int rating;
  const CourseDetailTestimonialCard({
    super.key,
    required this.image,
    required this.name,
    required this.comment,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacings.sm),
      child: GestureDetector(
        onTap: () {},
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).colorScheme.primary.withAlpha((0.1 * 255).toInt()),
            borderRadius: BorderRadius.circular(12),
          ),
          width: 320,
          child: Center(
            child: ListTile(
              isThreeLine: true,
              tileColor: AppColors.transparent,

              leading: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.asset(
                  image,
                  height: 50,
                  width: 50,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(name, style: Theme.of(context).textTheme.bodyLarge),
              subtitle: Center(
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        comment,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 3,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    SizedBox(height: AppSpacings.xs),
                    Row(
                      children: [
                        ...List.generate(
                          (rating),
                          (index) =>
                              Icon(Icons.star, color: AppColors.purpleAccent),
                        ),
                        ...List.generate(
                          (5 - rating),
                          (index) => Icon(
                            Icons.star_outline,
                            color: AppColors.purpleAccent,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
