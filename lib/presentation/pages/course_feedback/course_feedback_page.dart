import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/course_detail/course_detail_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/course_feedback/widgets/course_feedback_testimonial_card.dart';

import '../../../core/constants/app_spacings.dart';
import '../../../domain/entity/review.dart';

class CourseFeedbackPage extends StatelessWidget {
  final List<Review> reviews;
  const CourseFeedbackPage({super.key, required this.reviews});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacings.lg),
        child: ListView.builder(
          itemCount: reviews.length,
          itemBuilder: (context, index) {
            final review = reviews[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacings.sm),
              child: CourseFeedbackTestimonialCard(
                image: review.imageUrl,
                name: review.name,
                comment: review.comment,
                rating: review.rating,
              ),
            );
          },
        ),
      ),
    );
  }
}
