import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/data/course/firestore_course_repo.dart';
import 'package:growth_sprout_e_learning_app/data/mock_repo.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/domain/repos/auth_repo.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/navigation/navigation_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/my_learning/cubits/my_learning_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/my_learning/widgets/my_learning_completed_course_card.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/my_learning/widgets/my_learning_enrolled_course_card.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/my_learning/widgets/my_learning_loading_enrolled_card.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/cart_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/service_locator.dart';
import 'package:iconsax/iconsax.dart';
import '../../shared_widgets/chips/AppChoiceChip.dart';

class MyLearningPage extends StatefulWidget {
  const MyLearningPage({super.key});

  @override
  State<MyLearningPage> createState() => _MyLearningPageState();
}

class _MyLearningPageState extends State<MyLearningPage> {
  String selectedOption = 'Enrolled';
  final List<String> options = ['Enrolled', 'Completed'];
  final _myLearningCubit = MyLearningCubit(sl<FirestoreCourseRepo>());

  @override
  void initState() {
    super.initState();
    _myLearningCubit.getEnrolledCourses();
  }

  @override
  void dispose() {
    _myLearningCubit.close();
    super.dispose();
  }

  void _onChipSelected(String value) {
    setState(() {
      selectedOption = value;
    });

    if (value == 'Enrolled') {
      _myLearningCubit.getEnrolledCourses();
    } else if (value == 'Completed') {
      _myLearningCubit.getCompletedCourses();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _myLearningCubit,
      child: Scaffold(
        appBar: AppBar(
          title: Padding(
            padding: const EdgeInsets.only(left: AppSpacings.xs),
            child: Text('My Learning'),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: AppSpacings.lg),
              child: CartButton(itemCount: 0),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(AppSpacings.lg),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    height: 50,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: options.map((option) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: BlocBuilder<MyLearningCubit, MyLearningState>(
                            builder: (context, state) {
                              final isLoading = state is MyLearningLoading;
                              return AppChoiceChip(
                                option: option,
                                isDisabled: isLoading,
                                selectedOption: selectedOption,
                                onSelected: _onChipSelected,
                              );
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                SizedBox(height: AppSpacings.sectionSpacing),
                BlocBuilder<MyLearningCubit, MyLearningState>(
                  builder: (context, state) {
                    if (state is MyLearningLoading) {
                      return Column(
                        children: List.generate(
                          3,
                          (_) => Padding(
                            padding: EdgeInsets.only(bottom: AppSpacings.md),
                            child: MyLearningLoadingEnrolledCard(),
                          ),
                        ),
                      );
                    }

                    if (state is MyLearningFail) {
                      return Center(
                        child: Text('Fail to load courses: ${state.error}'),
                      );
                    }

                    if (state is MyLearningSuccess) {
                      if (state.courses != null && state.courses!.isNotEmpty) {
                        return Column(
                          children: List.generate(state.courses!.length, (
                            index,
                          ) {
                            final course = state.courses![index];
                            if (selectedOption == 'Completed') {
                              return MyLearningCompletedCourseCard(
                                course: course,
                              );
                            } else {
                              return MyLearningCourseCard(course: course);
                            }
                          }),
                        );
                      }
                      final isCompleted = selectedOption == 'Completed';
                      return Column(
                        children: [
                          SizedBox(height: 60),
                          SvgPicture.asset(
                            isCompleted
                                ? 'assets/images/illustration/e-learning.svg'
                                : 'assets/images/illustration/e-learning 2.svg',
                            height: 300,
                          ),
                          SizedBox(height: AppSpacings.md),

                          Center(
                            child: Text(
                              isCompleted
                                  ? 'No completed courses.'
                                  : 'No enrolled courses',
                            ),
                          ),
                          SizedBox(height: AppSpacings.md),

                          Text(
                            isCompleted
                                ? 'Find more courses now.'
                                : 'Find more courses and enroll.',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          SizedBox(height: AppSpacings.md),

                          FilledButton(
                            onPressed: () {
                              context.read<NavigationCubit>().navigateTo(1);
                            },
                            child: Text('Explore courses'),
                          ),
                        ],
                      );
                    }

                    return Center(child: Text('Unknown state'));
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
