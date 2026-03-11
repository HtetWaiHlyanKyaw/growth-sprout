import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';

class AchievementsPage extends StatelessWidget {
  const AchievementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Achievements')),
      body: Padding(
        padding: EdgeInsets.all(AppSpacings.lg),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SvgPicture.asset(
                  'assets/images/illustration/certificate.svg',
                  height: 300,
                ),
                SizedBox(height: AppSpacings.md),
                Text('No achievements available.'),
                SizedBox(height: AppSpacings.md),

                Text(
                  'Complete enrolled courses now.',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                SizedBox(height: AppSpacings.md),

                FilledButton(onPressed: () {}, child: Text('Explore courses')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
