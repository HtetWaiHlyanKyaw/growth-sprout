import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/widgets/app_button.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/widgets/app_form_textfield.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/widgets/app_textfield.dart';
import 'package:lottie/lottie.dart';

import '../widgets/app_logo.dart';

class ForgetPasswordPage extends StatelessWidget {
  const ForgetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController forgetPasswordController =
        TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacings.lg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/images/illustration/forget-password.svg',
                height: 300,
              ),
              const SizedBox(height: AppSpacings.sectionSpacing),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Reset password',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              //email field
              SizedBox(height: AppSpacings.sm),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'We will send a password recovery link through your email.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              SizedBox(height: AppSpacings.sectionSpacing),

              AppFormTextfield(
                textEditingController: forgetPasswordController,
                hintText: 'Email',
                errorMessage: 'Email is required',
              ),
              SizedBox(height: AppSpacings.sectionSpacing),
              AppButton(
                title: 'Submit',
                onPressed: () {
                  if (formKey.currentState!.validate()) {}
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
