import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_strings.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_cubit.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/widgets/app_form_textfield.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/home/home_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/home_scaffold_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/onboarding/onboarding.dart';

import '../../../../core/constants/app_spacings.dart';
import '../cubits/auth_state.dart';
import '../widgets/app_button.dart';
import '../widgets/app_logo.dart';
import '../widgets/app_or_divider.dart';
import '../widgets/app_social_icon_button.dart';
import '../widgets/app_textfield.dart';

class RegisterPage extends StatefulWidget {
  final void Function()? togglePage;
  const RegisterPage({super.key, required this.togglePage});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final TextEditingController nameController = TextEditingController();
    final TextEditingController confirmPasswordController =
        TextEditingController();

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is Authenticated) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => Onboarding()),
          );
        }
        if (state is AuthFail) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.error)));
        }
      },
      child: Scaffold(
        body: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            final isLoading = state is AuthLoading;

            return Form(
              key: formKey,
              child: SafeArea(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacings.lg,
                      vertical: AppSpacings.lg,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          //logo
                          Align(
                            alignment: Alignment.centerLeft,
                            child: AppLogo(),
                          ),
                          SizedBox(height: AppSpacings.lg),

                          //title
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Growth Sprout',
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              AppStrings.signUpHeadline,
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ),
                          //email field
                          SizedBox(height: AppSpacings.xl),

                          // name field
                          // AppTextfield(
                          //   textEditingController: nameController,
                          //   hintText: 'Name',
                          //   icon: Icons.person,
                          // ),
                          AppFormTextfield(
                            textEditingController: nameController,
                            hintText: 'Name',
                            errorMessage: 'Name is required',
                          ),

                          SizedBox(height: AppSpacings.md),

                          // AppTextfield(
                          //   textEditingController: emailController,
                          //   hintText: 'Email',
                          //   icon: Icons.email,
                          // ),
                          AppFormTextfield(
                            textEditingController: emailController,
                            hintText: 'Email',
                            errorMessage: 'Email is required',
                          ),

                          SizedBox(height: AppSpacings.md),

                          //password field
                          AppFormTextfield(
                            textEditingController: passwordController,
                            hintText: 'Password',
                            obscureText: true,
                            errorMessage: 'Password is required',
                          ),
                          SizedBox(height: AppSpacings.md),
                          // confirm password field
                          AppFormTextfield(
                            textEditingController: confirmPasswordController,
                            hintText: 'Confirm password',
                            obscureText: true,
                            errorMessage: 'Confirm password is required',
                          ),
                          //password field
                          SizedBox(height: AppSpacings.xl),
                          AppButton(
                            title: 'Register',
                            isLoading: isLoading,
                            onPressed: isLoading
                                ? null
                                : () {
                                    if (passwordController.text.trim() ==
                                        confirmPasswordController.text.trim()) {
                                      if (formKey.currentState!.validate()) {
                                        context.read<AuthCubit>().register(
                                          emailController.text.trim(),
                                          passwordController.text.trim(),
                                          nameController.text.trim(),
                                        );
                                      }
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Confirm password and password are not equal',
                                          ),
                                        ),
                                      );
                                    }
                                  },
                          ),

                          SizedBox(height: AppSpacings.lg),

                          //register link
                          GestureDetector(
                            onTap: isLoading ? null : widget.togglePage,
                            child: Text(
                              AppStrings.signUpLoginNow,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                          SizedBox(height: AppSpacings.md),

                          AppOrDivider(),
                          SizedBox(height: AppSpacings.md),
                          Text(
                            "Continue with",

                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          SizedBox(height: AppSpacings.lg),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              AppSocialIconButton(
                                isLoading: isLoading,
                                onPressed: () {},
                                icon: 'assets/images/logos/google.png',
                              ),

                              SizedBox(width: AppSpacings.lg),
                              AppSocialIconButton(
                                isLoading: isLoading,

                                onPressed: () {},
                                icon: 'assets/images/logos/facebook.png',
                              ),
                            ],
                          ),
                          //oauth
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
