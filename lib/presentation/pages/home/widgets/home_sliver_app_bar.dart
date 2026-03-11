import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/domain/entities/app_user.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/cart_button.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacings.dart';
import '../../../../feature/authentication/presentation/cubits/auth_cubit.dart';

class HomeSliverAppBar extends StatefulWidget {
  const HomeSliverAppBar({super.key});

  @override
  State<HomeSliverAppBar> createState() => _HomeSliverAppBarState();
}

class _HomeSliverAppBarState extends State<HomeSliverAppBar> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final secondaryColor = Theme.of(context).colorScheme.secondary;
    final AppUser? user = context.read<AuthCubit>().currentUser;

    return
    //   SliverAppBar(
    //   backgroundColor: primaryColor,
    //   pinned: true,
    //   collapsedHeight: 80,
    //   expandedHeight: 180,
    //   shape: RoundedRectangleBorder(
    //     borderRadius: BorderRadius.only(
    //       bottomLeft: Radius.circular(24),
    //       bottomRight: Radius.circular(24),
    //     ),
    //   ),
    //   flexibleSpace: FlexibleSpaceBar(
    //     collapseMode: CollapseMode.pin,
    //     titlePadding: EdgeInsets.zero,
    //     title: Padding(
    //       padding: const EdgeInsets.all(AppSpacings.md),
    //       child: Row(
    //         children: [
    //           HomeSearchBar(),
    //
    //           SizedBox(width: AppSpacings.sm),
    //           BlocBuilder<CourseStorageCubit, CourseStorageState>(
    //             builder: (context, state) {
    //               if (state is CourseStorageSuccess) {
    //                 if (state.courses != null && state.courses!.isNotEmpty) {
    //                   final itemCount = state.courses!.length;
    //                   return CartButton(
    //                     iconColor: Theme.of(context).colorScheme.primary,
    //                     // .withAlpha((0.5 * 255).toInt()),
    //                     backgroundColor: Theme.of(
    //                       context,
    //                     ).colorScheme.surface.withAlpha((0.9 * 255).toInt()),
    //                     itemCount: itemCount,
    //                   );
    //                 } else {
    //                   return CartButton(
    //                     itemCount: 0,
    //                     iconColor: Theme.of(context).colorScheme.primary,
    //                     // .withAlpha((0.5 * 255).toInt()),
    //                     backgroundColor: Theme.of(
    //                       context,
    //                     ).colorScheme.surface.withAlpha((0.9 * 255).toInt()),
    //                   );
    //                 }
    //               } else if (state is CourseStorageLoading) {
    //                 return SizedBox(
    //                   height: 30,
    //                   width: 30,
    //                   child: Center(child: PurpleCircularProgressIndicator()),
    //                 );
    //               }
    //               return SizedBox();
    //             },
    //           ),
    //         ],
    //       ),
    //     ),
    //
    //     background: Padding(
    //       padding: const EdgeInsets.only(
    //         left: AppSpacings.mdLg,
    //         right: AppSpacings.mdLg,
    //         bottom: 80,
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.end,
    //         children: [
    //           // headline
    //           Row(
    //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //             children: [
    //               Row(
    //                 children: [
    //                   Container(
    //                     padding: EdgeInsets.all(AppSpacings.xs),
    //                     decoration: BoxDecoration(
    //                       color: surfaceColor.withAlpha((0.2 * 255).toInt()),
    //
    //                       borderRadius: BorderRadius.circular(100),
    //                     ),
    //                     child: Image.asset(
    //                       'assets/images/logos/sprout.png',
    //                       color: AppColors.greenDarkText,
    //                       colorBlendMode: BlendMode.srcIn,
    //                       height: 50,
    //                     ),
    //                   ),
    //                   SizedBox(width: AppSpacings.md),
    //                   Column(
    //                     crossAxisAlignment: CrossAxisAlignment.start,
    //                     children: [
    //                       Text(
    //                         'Hi, ${getFirstName(user?.name ?? 'Learner')}',
    //                         style: TextStyle(
    //                           color: AppColors.greenDarkBackground,
    //                           fontSize: AppFontSizes.extraLarge,
    //
    //                           fontFamily: 'Poppins',
    //                           fontWeight: FontWeight.bold,
    //                         ),
    //                       ),
    //                       Text(
    //                         "Let's start learning",
    //                         style: TextStyle(
    //                           color: AppColors.greenDarkBackground,
    //                           fontSize: AppFontSizes.medium,
    //                           fontFamily: 'Manrope',
    //                           fontWeight: FontWeight.bold,
    //                         ),
    //                       ),
    //                     ],
    //                   ),
    //                 ],
    //               ),
    //               SizedBox(),
    //             ],
    //           ),
    //
    //           SizedBox(height: AppSpacings.lg),
    //
    //           // search bar
    //         ],
    //       ),
    //     ),
    //   ),
    // );
    AppBar(
      toolbarHeight: 100,
      backgroundColor: Theme.of(context).colorScheme.primary,
      title: Padding(
        padding: const EdgeInsets.only(left: AppSpacings.xs),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,

          children: [
            // AppLogo(),
            Container(
              padding: EdgeInsets.all(AppSpacings.xs),
              decoration: BoxDecoration(
                color: surfaceColor.withAlpha((0.2 * 255).toInt()),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Image.asset(
                'assets/images/logos/sprout.png',
                color: AppColors.greenDarkText,
                colorBlendMode: BlendMode.srcIn,
                height: 50,
              ),
            ),
            // Text(
            //   'Growth Sprout',
            //
            //   style: TextStyle(
            //     color: AppColors.greenDarkText,
            //     fontFamily: 'Poppins',
            //     fontWeight: FontWeight.bold,
            //   ),
            // ),
            SizedBox(width: AppSpacings.md),
            Text(
              'Hi, ${user!.name}',
              style: TextStyle(
                color: AppColors.greenDarkText,
                fontSize: Theme.of(context).textTheme.titleMedium!.fontSize,
                // fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.search,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: AppSpacings.lg),
          child: CartButton(
            itemCount: 0,
            iconColor: Theme.of(context).colorScheme.primary,
            // .withAlpha((0.5 * 255).toInt()),
            backgroundColor: Theme.of(
              context,
            ).colorScheme.surface.withAlpha((0.9 * 255).toInt()),
          ),
        ),
      ],
    );
  }
}
