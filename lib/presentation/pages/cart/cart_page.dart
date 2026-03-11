import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/data/course/course_storage_service.dart';
import 'package:growth_sprout_e_learning_app/data/mock_repo.dart';
import 'package:growth_sprout_e_learning_app/domain/repo/mock_domain_repo.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/course_storage_cubits/course_storage_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/navigation/navigation_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/cart/cubits/cart_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/cart/widgets/cart_course_card.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/cart/widgets/cart_course_loading_card.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/home/home_page.dart';
import 'package:iconsax/iconsax.dart';

import '../../../domain/entity/course.dart';
import '../../../service_locator.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final user = context.read<AuthCubit>().currentUser;
    return BlocProvider(
      create: (context) => CourseStorageCubit(
        sl<MockRepo>(),
        sl<CourseStorageService>(),
        user!.id,
        CourseStorageType.cart,
      ),
      child: Scaffold(
        appBar: AppBar(title: Text('Your Cart')),
        body: Padding(
          padding: const EdgeInsets.all(AppSpacings.lg),
          child: BlocBuilder<CourseStorageCubit, CourseStorageState>(
            builder: (context, state) {
              if (state is CourseStorageLoading) {
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('', style: Theme.of(context).textTheme.titleSmall),

                      SizedBox(height: AppSpacings.sectionSpacing),

                      Column(
                        children: List.generate(
                          3,
                          (index) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacings.md,
                            ),
                            child: CartCourseLoadingCard(),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              if (state is CourseStorageFail) {
                return Center(child: Text('Fail to fetch courses'));
              }

              if (state is CourseStorageSuccess) {
                final List<Course>? courses = state.courses;

                if (courses != null) {
                  final count = courses.length;

                  if (courses.isEmpty) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/images/illustration/cart.svg',
                          height: 300,
                        ),
                        SizedBox(height: AppSpacings.md),

                        Center(child: Text('No courses in the cart.')),
                        SizedBox(height: AppSpacings.md),

                        Center(
                          child: Text(
                            'Find more courses and add to cart.',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),
                        SizedBox(height: AppSpacings.md),
                        FilledButton(
                          onPressed: () {
                            Navigator.pop(context);
                            // context.read<NavigationCubit>().navigateTo(0);
                          },
                          child: Text('Explore courses'),
                        ),
                      ],
                    );
                  }
                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$count items',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        SizedBox(height: AppSpacings.sectionSpacing),
                        Column(
                          children: List.generate(
                            courses.length,
                            (index) => CartCourseCard(
                              course: courses[index],
                              remove: () {
                                context.read<CourseStorageCubit>().removeCourse(
                                  courses[index].id,
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return Center(child: Text('No courses available'));
              }
              return Center(child: Text('Unknown state'));
            },
          ),
        ),
      ),
    );
  }
}
