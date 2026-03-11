import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_cubit.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/widgets/app_form_textfield.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/rounded_filled_button.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/buttons/rounded_outlined_button.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/images/square_network_image.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/images/square_no_profile_image.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/section_heading.dart';
import 'package:iconsax/iconsax.dart';

class UpdateProflePage extends StatefulWidget {
  const UpdateProflePage({super.key});

  @override
  State<UpdateProflePage> createState() => _UpdateProflePageState();
}

class _UpdateProflePageState extends State<UpdateProflePage> {
  late TextEditingController emailController;
  late TextEditingController nameController;
  late TextEditingController genderController;
  late TextEditingController dateOfBirthController;
  late TextEditingController oldPasswordController;
  late TextEditingController newPasswordController;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<FormState> passwordFormKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthCubit>().currentUser;

    emailController = TextEditingController(text: user?.email);
    nameController = TextEditingController(text: user?.name);
    genderController = TextEditingController(text: user?.gender?.name ?? '');
    dateOfBirthController = TextEditingController();
    oldPasswordController = TextEditingController();
    newPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    nameController.dispose();
    genderController.dispose();
    dateOfBirthController.dispose();
    oldPasswordController.dispose();
    newPasswordController.dispose();
    super.dispose();
  }

  Future<DateTime?> openCalendar(BuildContext context) async {
    final value = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (value != null) {
      setState(() {
        dateOfBirthController.text = value.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.read<AuthCubit>().currentUser;

    return Scaffold(
      appBar: AppBar(title: Text('Edit your profile')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacings.lg),
          child: Column(
            children: [
              Form(
                key: formKey,
                child: Column(
                  children: [
                    SectionHeading(title: 'Basic information'),
                    SizedBox(height: AppSpacings.sectionSpacing),

                    // Profile Image
                    Align(
                      alignment: Alignment.centerLeft,
                      child: user!.profileUrl != null
                          ? SquareNetworkImage(
                              imageUrl: user.profileUrl!,
                              side: 220,
                            )
                          : SquareNoProfileImage(size: 220),
                    ),
                    SizedBox(height: AppSpacings.sectionSpacing),

                    AppFormTextfield(
                      textEditingController: nameController,
                      hintText: 'Username',
                      errorMessage: 'Name is required',
                    ),
                    SizedBox(height: AppSpacings.md),

                    AppFormTextfield(
                      textEditingController: emailController,
                      hintText: 'Email',
                      errorMessage: 'Email is required',
                    ),
                    SizedBox(height: AppSpacings.md),

                    // Date Picker
                    GestureDetector(
                      onTap: () async {
                        await openCalendar(context);
                      },
                      child: AbsorbPointer(
                        child: AppFormTextfield(
                          textEditingController: dateOfBirthController,
                          hintText: 'Date of Birth',
                          errorMessage: 'Date of birth is required',
                          readOnly: true,
                        ),
                      ),
                    ),

                    SizedBox(height: AppSpacings.sectionSpacing),
                    RoundedFilledButton(title: 'Update', onPressed: () {}),
                    SizedBox(height: AppSpacings.sectionSpacing),
                    Divider(
                      color: Theme.of(
                        context,
                      ).colorScheme.secondary.withAlpha(128),
                    ),
                  ],
                ),
              ),

              // Password Form
              Form(
                key: passwordFormKey,
                child: Column(
                  children: [
                    SizedBox(height: AppSpacings.sectionSpacing),
                    SectionHeading(title: 'Update your password'),
                    SizedBox(height: AppSpacings.sectionSpacing),

                    AppFormTextfield(
                      textEditingController: oldPasswordController,
                      hintText: 'Old password',
                      errorMessage: '',
                    ),
                    SizedBox(height: AppSpacings.md),

                    AppFormTextfield(
                      textEditingController: newPasswordController,
                      hintText: 'New password',
                      errorMessage: '',
                    ),
                    SizedBox(height: AppSpacings.sectionSpacing),

                    RoundedFilledButton(
                      title: 'Update password',
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
