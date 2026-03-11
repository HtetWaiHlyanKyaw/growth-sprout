import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_font_sizes.dart';
import 'package:growth_sprout_e_learning_app/data/course/firestore_course_repo.dart';
import 'package:growth_sprout_e_learning_app/data/mock_repo.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_cubit.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/widgets/app_logo.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/navigation/navigation_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/home/cubits/home_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/home/widgets/home_course_card.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/home/widgets/home_course_loading_card.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/home/widgets/home_sliver_app_bar.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/chips/AppChoiceChip.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/others/app_refresh_indicator.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/section_heading.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/cards/see_more_card.dart';
import '../../../core/constants/app_spacings.dart';
import '../../../feature/authentication/domain/entities/app_user.dart';
import '../../../service_locator.dart';
import '../../shared_widgets/buttons/cart_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

String selectedOption = 'All';
final List<String> options = [
  'All',
  'Technology',
  'Education',
  'Language',
  'General',
];

class _HomePageState extends State<HomePage> {
  final _homePageCubit = HomeCubit(sl<FirestoreCourseRepo>());

  @override
  void initState() {
    super.initState();
    _homePageCubit.getAllCourses();
  }

  @override
  void dispose() {
    _homePageCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final secondaryColor = Theme.of(context).colorScheme.secondary;
    final AppUser? user = context.read<AuthCubit>().currentUser;

    return BlocProvider(
      create: (_) => _homePageCubit,
      child: AppRefreshIndicator(
        onRefresh: () => _homePageCubit.getAllCourses(),
        child: Scaffold(
          appBar: AppBar(
            // backgroundColor: Theme.of(
            //   context,
            // ).colorScheme.secondary.withAlpha((0.2 * 255).toInt()),
            title: Row(
              children: [
                // AppLogo(size: 30),
                Padding(
                  padding: const EdgeInsets.only(left: AppSpacings.sm),
                  child: Text(
                    // 'Hi, ${user!.name}',
                    'Growth Sprout',
                  ),
                ),
              ],
            ),
            titleTextStyle: TextStyle(
              color: AppColors.greenText,
              fontFamily: 'Bricolage',
              fontWeight: FontWeight.bold,
              fontSize: AppFontSizes.extraLarge,
            ),
            actions: [
              IconButton(
                onPressed: () {
                  context.read<NavigationCubit>().navigateTo(1);
                },
                icon: Icon(
                  Icons.search,
                  color: Theme.of(context).colorScheme.inverseSurface,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: AppSpacings.lg),
                child: CartButton(
                  itemCount: 0,
                  iconColor: Theme.of(context).colorScheme.inverseSurface,
                  backgroundColor: AppColors.transparent,
                  // Theme.of(
                  //   context,
                  // ).colorScheme.surface.withAlpha((0.9 * 255).toInt()),
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacings.lg),
              child: Column(
                children: [
                  /// category
                  SectionHeading(title: 'Category'),
                  SizedBox(height: AppSpacings.sm),
                  _buildCategoryOptions(),
                  SizedBox(height: AppSpacings.lg),

                  /// new courses
                  _buildHeading('New Courses'),
                  SizedBox(height: AppSpacings.sm),
                  _buildCourseList(),
                  SizedBox(height: AppSpacings.lg),

                  /// Best Sellers
                  _buildHeading('Best Courses'),
                  SizedBox(height: AppSpacings.sm),
                  _buildCourseList(),
                ],
              ),
            ),
          ),
        ),

        // HomeSliverAppBar(),
      ),
    );
  }

  SizedBox _buildCategoryOptions() {
    return SizedBox(
      height: 50,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: options.map((option) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                final isLoading = state is HomeLoading;
                return AppChoiceChip(
                  option: option,
                  isDisabled: isLoading,
                  selectedOption: selectedOption,
                  onSelected: (value) {
                    setState(() {
                      selectedOption = value;
                    });
                  },
                );
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCourseList() {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return HomeCourseLoadingCard();
        } else if (state is HomeFail) {
          return Center(child: Text(state.e));
        } else if (state is HomeSuccess) {
          if (state.courses != null) {
            return SizedBox(
              height: 300,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  ...List.generate(
                    state.courses!.length,
                    (index) => HomeCourseCard(course: state.courses![index]),
                  ),

                  SeeMoreCard(onPressed: () {}, title: 'Load More'),
                ],
              ),
            );
          }
          return Center(child: Text('No courses available'));
        }
        return Center(child: Text('No Match States'));
      },
    );
  }

  Row _buildHeading(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SectionHeading(title: title),

        TextButton(
          onPressed: () {},
          child: Text(
            'See All',
            style: TextStyle(
              color: AppColors.purpleAccent,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.purpleAccent,
            ),
          ),
        ),
      ],
    );
  }
}
