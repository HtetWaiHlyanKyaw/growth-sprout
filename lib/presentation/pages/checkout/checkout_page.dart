import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_font_sizes.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/core/utils/time_formatter.dart';
import 'package:growth_sprout_e_learning_app/data/course/firestore_course_repo.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/course.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/checkout/cubits/checkout_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/rounded_filled_button.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/images/rounded_border_network_image.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/others/grey_divider.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/others/loading_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/section_heading.dart';

import '../../../service_locator.dart';

class CheckoutPage extends StatelessWidget {
  final Course course;
  const CheckoutPage({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CheckoutCubit(sl<FirestoreCourseRepo>()),
      child: Scaffold(
        appBar: AppBar(title: Text('Checkout')),
        body: BlocBuilder<CheckoutCubit, CheckoutState>(
          builder: (context, state) {
            if (state is CheckoutLoading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is CheckoutFail) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/images/illustration/error.svg',
                      height: 200,
                    ),
                    SizedBox(height: AppSpacings.sectionSpacing),
                    Text('Something went wrong.'),
                    SizedBox(height: AppSpacings.md),
                    Text(
                      'Failed to enroll in this course.',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    SizedBox(height: AppSpacings.md),
                    FilledButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Go back'),
                    ),
                  ],
                ),
              );
            }
            if (state is CheckoutSuccess) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/images/illustration/online-learning.svg',
                      height: 200,
                    ),
                    SizedBox(height: AppSpacings.sectionSpacing),
                    Text('successfully enrolled.'),
                    SizedBox(height: AppSpacings.md),
                    Text(
                      'Let\'s start learning.',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    SizedBox(height: AppSpacings.md),
                    FilledButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Continue'),
                    ),
                  ],
                ),
              );
            }
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacings.lg),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(AppSpacings.lg),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Theme.of(
                                context,
                              ).colorScheme.secondary.withAlpha(128),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RoundedBorderNetworkImage(
                                imageUrl: course.posterUrl,
                                height: 100,
                                width: 100,
                              ),
                              SizedBox(height: AppSpacings.lg),

                              // SectionHeading(title: course.title),
                              //
                              // SizedBox(height: AppSpacings.sectionSpacing),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SectionHeading(title: 'Title'),
                                  _buildHeading(course.title),
                                ],
                              ),
                              GreyDivider(),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SectionHeading(title: 'Instructor'),
                                  _buildHeading(course.instructorName),
                                ],
                              ),
                              GreyDivider(),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SectionHeading(title: 'Sections'),
                                  _buildHeading(
                                    course.sections.length.toString(),
                                  ),
                                ],
                              ),
                              GreyDivider(),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SectionHeading(title: 'Lessons'),
                                  _buildHeading(
                                    course.sections.first.lessons.length
                                        .toString(),
                                  ),
                                ],
                              ),
                              GreyDivider(),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SectionHeading(title: 'Duration'),
                                  _buildHeading(
                                    formatIntSecToMinAndSec(
                                      course
                                          .sections
                                          .first
                                          .lessons
                                          .first
                                          .duration,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: AppSpacings.md),
                        Container(
                          padding: EdgeInsets.all(AppSpacings.lg),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Theme.of(
                                context,
                              ).colorScheme.secondary.withAlpha(128),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SectionHeading(title: 'Payment'),
                                  _buildHeading('Visa Card'),
                                ],
                              ),

                              GreyDivider(),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SectionHeading(title: 'Price'),
                                  _buildHeading('\$ ${course.price ?? 'Free'}'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: Text('Choose Payment Method.'),
                        ),
                        SizedBox(height: AppSpacings.md),
                        RoundedFilledButton(
                          title: 'Pay Now',
                          onPressed: () {
                            context.read<CheckoutCubit>().addEnrolledCourse(
                              course,
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeading(String title) {
    return Text(title, style: TextStyle(fontSize: AppFontSizes.regular));
  }
}
