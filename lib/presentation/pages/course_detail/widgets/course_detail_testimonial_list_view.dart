import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/course_feedback/course_feedback_page.dart';

import '../../../../domain/entity/review.dart';
import '../../../shared_widgets/cards/see_more_card.dart';
import '../course_detail_page.dart';
import 'course_detail_testimonial_card.dart';

class CourseDetailTestimonialListView extends StatelessWidget {
  final List<Review> reviews;
  const CourseDetailTestimonialListView({super.key, required this.reviews});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          ...reviews.map(
            (review) => CourseDetailTestimonialCard(
              image: review.imageUrl,
              name: review.name,
              comment: review.comment,
              rating: review.rating,
            ),
          ),

          SeeMoreCard(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CourseFeedbackPage(reviews: reviews),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
