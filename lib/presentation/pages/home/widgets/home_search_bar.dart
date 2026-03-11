import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/navigation/navigation_cubit.dart';

import '../../../../core/constants/app_spacings.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final surfaceColor = Theme.of(context).colorScheme.surface;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          context.read<NavigationCubit>().navigateTo(1);
        },
        child: Container(
          padding: EdgeInsets.all(AppSpacings.mdSm),
          decoration: BoxDecoration(
            color: surfaceColor.withAlpha((0.9 * 255).toInt()),
            borderRadius: BorderRadius.circular(100),
          ),
          child: Row(
            children: [
              Icon(
                Icons.search,
                color: Theme.of(
                  context,
                ).colorScheme.inverseSurface.withAlpha((0.5 * 255).toInt()),
                size: 16,
              ),
              SizedBox(width: AppSpacings.mdSm),
              Text(
                'Search',
                style: TextStyle(
                  color: Theme.of(
                    context,
                  ).colorScheme.inverseSurface.withAlpha((0.5 * 255).toInt()),
                  fontSize: AppSpacings.mdSm,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
