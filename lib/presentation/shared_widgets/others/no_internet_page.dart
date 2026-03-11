import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/constants/app_spacings.dart';

class NoInternetPage extends StatelessWidget {
  const NoInternetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon(
            //   Iconsax.wifi_square,
            //   size: 120,
            //   color: Theme.of(context).colorScheme.secondary.withAlpha(64),
            // ),
            SvgPicture.asset(
              'assets/images/illustration/no-internet.svg',
              height: 300,
            ),
            SizedBox(height: AppSpacings.sectionSpacing),
            Text('You are offline'),
            SizedBox(height: AppSpacings.md),
            Text(
              'Please check your Internet.',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            SizedBox(height: AppSpacings.md),
            FilledButton(onPressed: () {}, child: Text('Retry')),
          ],
        ),
      ),
    );
  }
}
