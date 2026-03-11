import 'package:flutter/material.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';

class AppRefreshIndicator extends StatelessWidget {
  final Widget child;
  final Future<void> Function() onRefresh;
  const AppRefreshIndicator({
    super.key,
    required this.child,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 40.0,
      edgeOffset: 0,
      strokeWidth: 2,
      color: AppColors.purpleAccent,
      onRefresh: onRefresh,
      child: child,
    );
  }
}
