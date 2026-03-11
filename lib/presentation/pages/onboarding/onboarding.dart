import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/widgets/app_button.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/home_scaffold_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/rounded_filled_button.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/images/rounded_border_image.dart';
import 'package:lottie/lottie.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildPage(
        'assets/images/illustration/course-choosing.svg',
        'Choose your favorite course',
        'More than hundreds of courses from top instructors around the world are available on our platform.',
      ),
      _buildPage(
        'assets/images/illustration/online-learning.svg',
        'Study at your own pace',
        'Our platform offers flexible video-based courses for your enjoyable learning environment.',
      ),
      _buildPage(
        'assets/images/illustration/certificate.svg',

        'Excel at your profession',
        'Enhance your skills at Growth Sprout now for work and personal development.',
      ),
    ];
    final PageController controller = PageController();
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => HomeScaffoldPage()),
              );
            },
            child: Text('skip'),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: controller,
              children: List.generate(pages.length, (index) => pages[index]),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(bottom: AppSpacings.sectionSpacing),
            child: SmoothPageIndicator(
              controller: controller,
              count: 3,
              effect: WormEffect(
                dotHeight: 10,
                dotWidth: 20,
                activeDotColor: AppColors.purpleAccent,
                dotColor: Theme.of(context).colorScheme.secondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(String image, String headline, String body) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacings.lg),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Lottie.asset(image, repeat: true),
            SvgPicture.asset(image),
            SizedBox(height: AppSpacings.sectionSpacing),
            Text(headline, style: Theme.of(context).textTheme.headlineSmall),
            SizedBox(height: AppSpacings.md),

            Text(body),
            SizedBox(height: AppSpacings.sectionSpacing),
            //
            // RoundedFilledButton(title: 'Next', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
