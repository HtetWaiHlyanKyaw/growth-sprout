import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/data/app_user/app_user_storage_service.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/app_user_storage_cubits/app_user_storage_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/course_storage_cubits/course_storage_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/navigation/navigation_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/theme/theme_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/home/home_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/profile/profile_page.dart';
import 'package:iconsax/iconsax.dart';
import '../../data/course/course_storage_service.dart';
import '../../data/mock_repo.dart';
import 'explore/explore_page.dart';
import 'my_learning/my_learning_page.dart';
import 'package:growth_sprout_e_learning_app/service_locator.dart';

class HomeScaffoldPage extends StatelessWidget {
  const HomeScaffoldPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      HomePage(),
      ExplorePage(),
      MyLearningPage(),
      ProfilePage(),
    ];
    final user = context.read<AuthCubit>().currentUser;
    return BlocProvider(
      create: (context) => NavigationCubit(),
      child: BlocProvider(
        create: (context) => CourseStorageCubit(
          sl<MockRepo>(),
          sl<CourseStorageService>(),
          user!.id,
          CourseStorageType.cart,
        )..getAllCourses(),
        child: BlocProvider(
          create: (context) =>
              AppUserStorageCubit(sl<AppUserStorageService>(), user!.id),
          child: BlocListener<AppUserStorageCubit, AppUserStorageState>(
            listener: (context, state) {
              if (state is AppUserStorageSuccess) {
                final dark = state.userPreferences['dark_mode'] ?? true;
                if (dark) {
                  context.read<ThemeCubit>().changeToDarkMode();
                } else {
                  context.read<ThemeCubit>().changeToLightMode();
                }
              }
            },
            child: BlocBuilder<NavigationCubit, int>(
              builder: (context, index) {
                return Scaffold(
                  body: _pages[index],
                  bottomNavigationBar: BottomNavigationBar(
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.secondary.withAlpha((0.1 * 255).toInt()),
                    currentIndex: index,
                    onTap: (index) {
                      context.read<NavigationCubit>().navigateTo(index);
                    },
                    selectedItemColor: Theme.of(context).colorScheme.primary,
                    unselectedItemColor: Theme.of(
                      context,
                    ).colorScheme.secondary,
                    elevation: 0,
                    enableFeedback: false,
                    type: BottomNavigationBarType.fixed,
                    iconSize: 20,
                    items: [
                      BottomNavigationBarItem(
                        icon: Icon(Iconsax.home),
                        label: 'Home',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Iconsax.global_search),
                        label: 'Explore',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Iconsax.book),
                        label: 'My Learning',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Iconsax.user),
                        label: 'Profile',
                      ),
                      // BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.house)),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
