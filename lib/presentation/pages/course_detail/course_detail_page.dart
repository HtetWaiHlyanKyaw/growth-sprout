import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/data/course/course_storage_service.dart';
import 'package:growth_sprout_e_learning_app/data/mock_repo.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/lesson.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/course_storage_cubits/course_storage_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/checkout/checkout_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/course_detail/widgets/course_detail_course_subsection.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/course_detail/widgets/course_detail_outline_list_view.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/course_detail/widgets/course_detail_testimonial_list_view.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/lesson/cubits/lesson_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/lesson/lesson_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/add_to_cart_button.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/save_button.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/section_heading.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/course/firestore_course_repo.dart';
import '../../../domain/entity/course.dart';
import '../../../domain/entity/review.dart';
import '../../../service_locator.dart';
import '../../shared_widgets/buttons/rounded_filled_button.dart';
import '../../shared_widgets/images/rounded_border_network_image.dart';

class CourseDetailPage extends StatefulWidget {
  final Course course;
  const CourseDetailPage({super.key, required this.course});

  @override
  State<CourseDetailPage> createState() => _CourseDetailPageState();
}

class _CourseDetailPageState extends State<CourseDetailPage> {
  late List<Review> reviews;
  late double averageRating;

  @override
  void initState() {
    super.initState();
    reviews = widget.course.reviews;
    _calculateAverage();
  }

  void _calculateAverage() {
    if (reviews.isEmpty) {
      averageRating = 0;
    } else {
      averageRating =
          reviews.map((r) => r.rating).reduce((a, b) => a + b) / reviews.length;
      print(averageRating);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.read<AuthCubit>().currentUser;
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacings.lg),
          child: SingleChildScrollView(
            child: Column(
              children: [
                /// poster
                BlocProvider(
                  create: (context) => CourseStorageCubit(
                    sl<MockRepo>(),
                    sl<CourseStorageService>(),
                    user!.id,
                    CourseStorageType.cart,
                  ),

                  child: BlocListener<CourseStorageCubit, CourseStorageState>(
                    listener: (context, state) {
                      if (state is CourseStorageLoading) {
                        _showLoadingSnackBar();
                      }
                    },
                    child: Stack(
                      children: [
                        RoundedBorderNetworkImage(
                          imageUrl: widget.course.posterUrl,
                          height: 240,
                          width: double.infinity,
                        ),

                        Positioned(
                          top: 10,
                          right: 12,
                          child: Row(
                            children: [
                              // SaveButton(),
                              BlocBuilder<
                                CourseStorageCubit,
                                CourseStorageState
                              >(
                                builder: (context, state) {
                                  if (state is CourseStorageLoading) {
                                    // Disabled button
                                    // return AddToCartButton(onPressed: null);
                                    return Padding(
                                      padding: const EdgeInsets.all(
                                        AppSpacings.mdSm,
                                      ),
                                      child: SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      ),
                                    );
                                  }
                                  if (state is CourseStorageSuccess) {
                                    final isAdded = context
                                        .read<CourseStorageCubit>()
                                        .isCourseAdded(widget.course.id);

                                    return isAdded
                                        ? _buildSavedCartButton(context)
                                        : _buildAddCartButton(context);
                                  }
                                  return AddToCartButton(onPressed: null);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: AppSpacings.sectionSpacing),

                /// title
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    widget.course.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                SizedBox(height: AppSpacings.sm),

                /// rating
                Row(
                  children: [
                    ...List.generate(
                      averageRating.toInt(),
                      (_) => Icon(Icons.star, color: AppColors.purpleAccent),
                    ),
                    ...List.generate(
                      5 - averageRating.toInt(),
                      (_) => Icon(
                        Icons.star_border,
                        color: AppColors.purpleAccent,
                      ),
                    ),
                    Text(' (126 Reviews)'),
                  ],
                ),
                SizedBox(height: AppSpacings.sm),

                /// enrolled people
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '12,03 enrolled',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                SizedBox(height: AppSpacings.lg),

                /// instructor
                CourseDetailCourseSubsection(
                  title: 'Instructor',
                  value: widget.course.instructorName,
                ),
                SizedBox(height: AppSpacings.md),

                /// description
                CourseDetailCourseSubsection(
                  title: 'About the course',
                  value: widget.course.description,
                ),
                SizedBox(height: AppSpacings.md),

                /// duration
                CourseDetailCourseSubsection(
                  title: 'Duration',
                  value: '120 hrs',
                ),
                SizedBox(height: AppSpacings.md),

                /// sections
                CourseDetailCourseSubsection(
                  title: 'Sections',
                  value: '3 sections',
                ),
                SizedBox(height: AppSpacings.sectionSpacing),

                /// course outline
                SectionHeading(title: 'Course Outline'),
                SizedBox(height: AppSpacings.lg),
                CourseDetailOutlineListView(sections: widget.course.sections),
                SizedBox(height: AppSpacings.sectionSpacing),

                /// testimonials
                SectionHeading(title: 'Student Feedback'),
                SizedBox(height: AppSpacings.lg),
                CourseDetailTestimonialListView(reviews: widget.course.reviews),
                SizedBox(height: AppSpacings.lg),

                // AppButton(title: '\$ 29.99 ', onPressed: () {}),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(
          left: AppSpacings.lg,
          right: AppSpacings.lg,
          bottom: AppSpacings.lg,
        ),
        child: BlocProvider(
          create: (context) =>
              LessonCubit(sl<FirestoreCourseRepo>())
                ..isCourseEnrolled(widget.course),
          child: BlocBuilder<LessonCubit, LessonState>(
            builder: (context, state) {
              if (state is LessonLoading) {
                return RoundedFilledButton(title: '', onPressed: null);
              }
              if (state is LessonFail) {
                return Center(
                  child: Text('Failed to find the course. ${state.error}'),
                );
              }
              if (state is LessonEnrolledSuccess) {
                final status = state.status;
                return status
                    ? RoundedFilledButton(
                        title: 'Resume',
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      )
                    : RoundedFilledButton(
                        title: widget.course.price != null
                            ? '\$ ${widget.course.price}'
                            : 'Enroll for free',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  CheckoutPage(course: widget.course),
                            ),
                          );
                        },
                      );
              }
              return Center(child: Text('Unknown state'));
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSavedCartButton(BuildContext context) {
    return SizedBox(
      child: FilledButton.icon(
        label: Text('Cart'),
        style: FilledButton.styleFrom(backgroundColor: AppColors.purpleAccent),
        icon: Icon(Icons.check),
        onPressed: () {
          context.read<CourseStorageCubit>().removeCourse(widget.course.id);
        },
      ),
    );
  }

  Widget _buildAddCartButton(BuildContext context) {
    return AddToCartButton(
      onPressed: () {
        context.read<CourseStorageCubit>().addCourse(widget.course.id);
      },
      icon: null,
    );
  }

  void _showLoadingSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        showCloseIcon: true,
        behavior: SnackBarBehavior.floating,
        content: Text('updating your cart.'),
      ),
    );
  }
}
