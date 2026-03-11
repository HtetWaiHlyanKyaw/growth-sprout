import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';

class PurpleCircularProgressIndicator extends StatelessWidget {
  const PurpleCircularProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(color: AppColors.purpleAccent);
  }
}
