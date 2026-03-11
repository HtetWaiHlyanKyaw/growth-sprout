import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/theme/theme_cubit.dart';

import '../../../../core/constants/app_spacings.dart';

class AppLogo extends StatelessWidget {
  final double size;
  const AppLogo({super.key, this.size = 60});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(size / 10),

      decoration: BoxDecoration(
        color: Theme.of(
          context,
        ).colorScheme.primary.withAlpha((0.2 * 255).toInt()),

        borderRadius: BorderRadius.circular(100),
      ),
      child: Image.asset(
        'assets/images/logos/sprout.png',
        width: size,
        color: Theme.of(context).colorScheme.primary,
        colorBlendMode: BlendMode.srcIn,
        fit: BoxFit.contain,
      ),
    );
  }
}
