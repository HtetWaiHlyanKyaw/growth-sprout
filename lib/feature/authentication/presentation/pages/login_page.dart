import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_strings.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_cubit.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_state.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/pages/forget_password_page.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/widgets/app_form_textfield.dart';

import 'package:growth_sprout_e_learning_app/presentation/pages/home_scaffold_page.dart';

import '../widgets/app_button.dart';
import '../widgets/app_logo.dart';
import '../widgets/app_or_divider.dart';
import '../widgets/app_social_icon_button.dart';

class LoginPage extends StatefulWidget {
  final void Function()? togglePage;
  const LoginPage({super.key, required this.togglePage});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is Authenticated) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => HomeScaffoldPage()),
          );
        }
        if (state is AuthFail) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.error, style: TextStyle(color: Colors.white)),
              backgroundColor: Colors.red.shade400,
            ),
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacings.lg,
                vertical: AppSpacings.lg,
              ),
              child: BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) {
                  final isLoading = state is AuthLoading;
                  return SingleChildScrollView(
                    child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          //logo
                          Align(
                            alignment: Alignment.centerLeft,
                            child: AppLogo(),
                          ),
                          SizedBox(height: AppSpacings.lg),

                          // ),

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
                              AppStrings.loginHeadline,
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ),
                          //email field
                          SizedBox(height: AppSpacings.xl),

                          AppFormTextfield(
                            textEditingController: emailController,
                            hintText: 'Email',
                            errorMessage: 'Email is required',
                          ),

                          //password field
                          SizedBox(height: AppSpacings.md),

                          AppFormTextfield(
                            textEditingController: passwordController,
                            hintText: 'Password',
                            errorMessage: 'Password is required',
                            obscureText: true,
                          ),
                          SizedBox(height: AppSpacings.md),

                          //forget password
                          GestureDetector(
                            onTap: isLoading
                                ? null
                                : () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => ForgetPasswordPage(),
                                      ),
                                    );
                                  },
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                AppStrings.loginForgetPassword,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ),
                          SizedBox(height: AppSpacings.xl),
                          //submit button with
                          AppButton(
                            title: 'Login',
                            isLoading: isLoading,
                            onPressed: isLoading
                                ? null
                                : () {
                                    if (formKey.currentState!.validate()) {
                                      context.read<AuthCubit>().login(
                                        emailController.text.trim(),
                                        passwordController.text.trim(),
                                      );
                                    }
                                  },
                          ),

                          SizedBox(height: AppSpacings.lg),

                          //register link
                          GestureDetector(
                            onTap: isLoading ? null : widget.togglePage,
                            child: Text(
                              AppStrings.loginRegisterNow,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                          SizedBox(height: AppSpacings.md),

                          //oauth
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
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
