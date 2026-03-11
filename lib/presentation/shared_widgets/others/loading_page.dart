import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/widgets/app_logo.dart';

import '../../cubits/theme/theme_cubit.dart';

class LoadingPage extends StatelessWidget {
  final String text;
  const LoadingPage({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: AppColors.greenText,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Spacer(),

          Center(child: AppLogo()),
          SizedBox(height: AppSpacings.md),
          Text(
            'Growth Sprout',
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontSize: Theme.of(context).textTheme.titleMedium!.fontSize,
              fontFamily: 'Bricolage',
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 32), // optional bottom space
            // child: CircularProgressIndicator(),
            child: Text(text),
          ),
        ],
      ),
    );
  }
}
