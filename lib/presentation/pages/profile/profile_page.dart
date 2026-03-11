import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_cubit.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_state.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/pages/auth_gate.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/pages/auth_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/achievements/achievements_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/settings/settings_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/update_profile/update_profle_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/cart_button.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/rounded_outlined_button.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/images/square_network_image.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/images/square_no_profile_image.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/others/grey_divider.dart';
import 'package:iconsax/iconsax.dart';

import '../../../feature/authentication/domain/entities/app_user.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppUser? user = context.read<AuthCubit>().currentUser;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is Unauthenticated) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => AuthGate()),
          );
        }
        if (state is AuthFail) {
          debugPrint('Error ${state.error}');
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Padding(
            padding: const EdgeInsets.only(left: AppSpacings.xs),
            child: Text('Your Account'),
          ),
          actions: [
            // Padding(
            //   padding: const EdgeInsets.only(right: AppSpacings.lg),
            //   child: CartButton(),
            // ),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.all(AppSpacings.lg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // profile photo
                  ClipOval(
                    child: user!.profileUrl != null
                        ? SquareNetworkImage(
                            imageUrl: user.profileUrl!,
                            side: 160,
                          )
                        : SquareNoProfileImage(size: 160),
                  ),

                  SizedBox(height: AppSpacings.sectionSpacing),

                  // name
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        user.name,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => UpdateProflePage(),
                            ),
                          );
                        },
                        icon: Icon(Iconsax.edit),
                        color: AppColors.greenText,
                        style: IconButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                  user.dateOfBirth?.toString() != null &&
                          user.gender?.name.toString() != null
                      ? Text(
                          '${user.dateOfBirth?.toString()}'
                          ' | '
                          '${user.gender?.name.toString()}',
                          style: Theme.of(context).textTheme.titleSmall,
                        )
                      :
                        // Container(
                        //         decoration: BoxDecoration(
                        //           border: Border.all(
                        //             color: Theme.of(context).colorScheme.secondary,
                        //           ),
                        //           borderRadius: BorderRadius.circular(8),
                        //         ),
                        //         child: Padding(
                        //           padding: const EdgeInsets.all(8.0),
                        //           child: Text(
                        //             'Update your basic information',
                        //             style: TextStyle(
                        //               color: Theme.of(context).colorScheme.secondary,
                        //             ),
                        //           ),
                        //         ),
                        //       ),
                        SizedBox(),

                  Text(
                    user.email,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  SizedBox(height: AppSpacings.sectionSpacing),

                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     Text(
                  //       'Courses',
                  //       style: Theme.of(context).textTheme.titleSmall,
                  //     ),
                  //     IconButton(
                  //       onPressed: () {},
                  //       icon: Icon(
                  //         Icons.chevron_right,
                  //         color: AppColors.greenText,
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // SizedBox(height: AppSpacings.sm),
                  //
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  //   children: [
                  //     Text(
                  //       '12 Completed',
                  //       style: Theme.of(context).textTheme.bodyLarge,
                  //     ),
                  //     Text(
                  //       '20 Enrolled',
                  //       style: Theme.of(context).textTheme.bodyLarge,
                  //     ),
                  //   ],
                  // ),
                  GreyDivider(),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     Text(
                  //       'Settings',
                  //       style: Theme.of(context).textTheme.titleSmall,
                  //     ),
                  //     IconButton(
                  //       onPressed: () {
                  //         Navigator.push(
                  //           context,
                  //           MaterialPageRoute(builder: (_) => SettingsPage()),
                  //         );
                  //       },
                  //       icon: Icon(
                  //         Icons.chevron_right,
                  //         color: AppColors.greenText,
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  SizedBox(height: AppSpacings.sm),

                  Column(
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.all(0),

                        leading: Icon(
                          Iconsax.award,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        splashColor: Colors.transparent,

                        title: Text('Achievements'),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AchievementsPage(),
                            ),
                          );
                        },
                      ),

                      ListTile(
                        contentPadding: EdgeInsets.all(0),

                        leading: Icon(
                          Iconsax.setting,
                          color: Theme.of(context).colorScheme.primary,
                        ),

                        splashColor: Colors.transparent,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => SettingsPage()),
                          );
                        },
                        title: Text('Settings'),
                      ),

                      ListTile(
                        contentPadding: EdgeInsets.all(0),
                        leading: Icon(
                          Iconsax.info_circle,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        splashColor: Colors.transparent,

                        title: Text('About'),
                      ),

                      ListTile(
                        contentPadding: EdgeInsets.all(0),

                        leading: Icon(
                          Iconsax.message_question,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        splashColor: Colors.transparent,

                        title: Text('Help'),
                      ),

                      BlocBuilder<AuthCubit, AuthState>(
                        builder: (context, state) {
                          final isLoading = state is AuthLoading;

                          return ListTile(
                            contentPadding: EdgeInsets.all(0),
                            onTap: isLoading
                                ? () {}
                                : () async {
                                    await logout(context);
                                  },
                            leading: Icon(
                              Iconsax.logout,
                              color: Theme.of(context).colorScheme.error,
                            ),
                            splashColor: Colors.transparent,

                            title: Text(
                              'Logout',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
              //
              // BlocBuilder<AuthCubit, AuthState>(
              //   builder: (context, state) {
              //     final isLoading = state is AuthLoading;
              //     return RoundedOutlinedButton(
              //       title: 'Log out',
              //       isLoading: isLoading,
              //       onPressed: () async {
              //         await logout(context);
              //       },
              //       color: Colors.red,
              //     );
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> logout(BuildContext context) async {
    await context.read<AuthCubit>().logout();
  }
}
