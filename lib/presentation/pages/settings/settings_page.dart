// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';
// import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
// import 'package:growth_sprout_e_learning_app/data/app_user/app_user_storage_service.dart';
// import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_cubit.dart';
// import 'package:growth_sprout_e_learning_app/presentation/cubits/app_user_storage_cubits/app_user_storage_cubit.dart';
// import 'package:iconsax/iconsax.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../cubits/theme/theme_cubit.dart';
//
// class SettingsPage extends StatefulWidget {
//   const SettingsPage({super.key});
//
//   @override
//   State<SettingsPage> createState() => _SettingsPageState();
// }
//
// class _SettingsPageState extends State<SettingsPage> {
//   bool notifications = true;
//   bool darkMode = true;
//   bool downloadWithWifi = true;
//
//   void toggleNotificationsSwitch(bool value) {
//     setState(() {
//       notifications = value;
//     });
//   }
//
//   void toggleDownloadWithWifiSwitch(bool value) {
//     setState(() {
//       downloadWithWifi = value;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final isDark =
//         context.watch<ThemeCubit>().state.themeMode == ThemeMode.dark;
//     final user = context.read<AuthCubit>().currentUser;
//     return BlocProvider(
//       create: (context) =>
//           AppUserStorageCubit(AppUserStorageService(), user!.id),
//       child: Scaffold(
//         appBar: AppBar(title: Text('Settings')),
//         body: BlocBuilder<AppUserStorageCubit, AppUserStorageState>(
//           builder: (context, state) {
//             if (state is AppUserStorageLoading) {
//               return Center(child: CircularProgressIndicator());
//             }
//             if (state is AppUserStorageFail) {
//               return Center(child: Text('Fail to obtain user preferences.'));
//             }
//             if (state is AppUserStorageSuccess) {
//               return ListView(
//                 padding: const EdgeInsets.all(AppSpacings.lg),
//                 children: [
//                   buildTitle(string: 'General'),
//                   SizedBox(height: AppSpacings.md),
//                   buildSwitchButton(
//                     string: 'Notifications',
//                     icon: Iconsax.notification,
//                     isSwitched: notifications,
//                     onChanged: toggleNotificationsSwitch, // Updates the state
//                   ),
//                   buildSwitchButton(
//                     string: 'Dark-Mode',
//                     icon: Iconsax.moon,
//                     isSwitched: isDark,
//                     onChanged: (bool value) {
//                       context.read<ThemeCubit>().toggleTheme();
//                     },
//                   ),
//                   SizedBox(height: AppSpacings.md),
//                   buildTitle(string: 'Preference'),
//                   SizedBox(height: AppSpacings.md),
//                   buildSwitchButton(
//                     string: 'Download (Wifi only)',
//                     icon: Iconsax.document_download,
//                     isSwitched: downloadWithWifi,
//                     onChanged: toggleDownloadWithWifiSwitch,
//                   ),
//                   SizedBox(height: AppSpacings.md),
//                   buildTitle(string: 'Account'),
//                   SizedBox(height: AppSpacings.md),
//
//                   buildButton(
//                     string: 'Delete account',
//                     icon: Iconsax.trash,
//                     color: Theme.of(context).colorScheme.error,
//                     onPressed: () {},
//                   ),
//                 ],
//               );
//             }
//             return Center(child: Text('Unkown state.'));
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget buildTitle({required String string, double size = 18}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 10.0),
//       child: Text(string, style: Theme.of(context).textTheme.titleSmall),
//     );
//   }
//
//   Widget buildSwitchButton({
//     required String string,
//     required IconData icon,
//     required bool isSwitched,
//     required Function(bool) onChanged,
//     bool showArrow = false,
//   }) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: AppSpacings.md),
//       child: ListTile(
//         contentPadding: EdgeInsets.symmetric(
//           vertical: AppSpacings.md,
//           horizontal: AppSpacings.lg,
//         ),
//         tileColor: Theme.of(
//           context,
//         ).colorScheme.secondary.withAlpha((0.1 * 255).toInt()),
//         splashColor: Colors.transparent,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         title: Text(string, style: Theme.of(context).textTheme.bodyLarge),
//         iconColor: AppColors.greenText,
//         leading: Icon(icon),
//         trailing: Transform.scale(
//           scale: 0.8,
//           child: CupertinoSwitch(
//             value: isSwitched,
//             onChanged: onChanged, // Toggle state here
//             activeTrackColor: AppColors.purpleAccent,
//           ),
//         ),
//         onTap: () => onChanged(!isSwitched),
//       ),
//     );
//   }
//
//   Widget buildButton({
//     required String string,
//     required IconData icon,
//     required Function() onPressed,
//     Color? color,
//     bool showArrow = false,
//   }) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: AppSpacings.md),
//       child: ListTile(
//         contentPadding: EdgeInsets.symmetric(
//           vertical: AppSpacings.md,
//           horizontal: AppSpacings.lg,
//         ),
//         tileColor: color == null
//             ? Theme.of(
//                 context,
//               ).colorScheme.secondary.withAlpha((0.1 * 255).toInt())
//             : color.withAlpha(25),
//         splashColor: Colors.transparent,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         title: Text(
//           string,
//           style: TextStyle(
//             color: color ?? Theme.of(context).colorScheme.inverseSurface,
//           ),
//         ),
//         iconColor: color ?? AppColors.greenText,
//         leading: Icon(icon),
//         onTap: () => onPressed,
//       ),
//     );
//   }
// }

// settings_page.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/data/app_user/app_user_storage_service.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/app_user_storage_cubits/app_user_storage_cubit.dart';
import 'package:iconsax/iconsax.dart';
import 'package:growth_sprout_e_learning_app/service_locator.dart';

import '../../cubits/theme/theme_cubit.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.read<AuthCubit>().currentUser!;
    return BlocProvider(
      create: (_) => AppUserStorageCubit(sl<AppUserStorageService>(), user.id),
      child: const SettingsView(),
    );
    // );
  }
}

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.read<ThemeCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: BlocBuilder<AppUserStorageCubit, AppUserStorageState>(
        builder: (context, state) {
          if (state is AppUserStorageLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is AppUserStorageFail) {
            return Center(
              child: Text('Failed to load settings: ${state.error}'),
            );
          }

          if (state is AppUserStorageSuccess) {
            final prefs = state.userPreferences;
            final bool notifications = prefs['notifications'] ?? true;
            final bool darkMode = prefs['dark_mode'] ?? true;
            if (darkMode) {
              context.read<ThemeCubit>().changeToDarkMode();
            }
            final bool downloadWithWifi = prefs['download_with_wifi'] ?? false;

            return ListView(
              padding: const EdgeInsets.all(AppSpacings.lg),
              children: [
                buildTitle(context, 'General'),
                const SizedBox(height: AppSpacings.md),
                buildSwitchButton(
                  context: context,
                  string: 'Notifications',
                  icon: Iconsax.notification,
                  isSwitched: notifications,
                  onChanged: (value) {
                    _updatePreferences(
                      context,
                      notifications: value,
                      darkMode: darkMode,
                      downloadWithWifi: downloadWithWifi,
                    );
                  },
                ),
                buildSwitchButton(
                  context: context,
                  string: 'Dark Mode',
                  icon: Iconsax.moon,
                  isSwitched: darkMode,
                  onChanged: (value) {
                    themeCubit.toggleTheme();
                    _updatePreferences(
                      context,
                      notifications: notifications,
                      darkMode: value,
                      downloadWithWifi: downloadWithWifi,
                    );
                  },
                ),
                const SizedBox(height: AppSpacings.md),
                buildTitle(context, 'Preference'),
                const SizedBox(height: AppSpacings.md),
                buildSwitchButton(
                  context: context,
                  string: 'Download (WiFi only)',
                  icon: Iconsax.document_download,
                  isSwitched: downloadWithWifi,
                  onChanged: (value) {
                    _updatePreferences(
                      context,
                      notifications: notifications,
                      darkMode: darkMode,
                      downloadWithWifi: value,
                    );
                  },
                ),
                const SizedBox(height: AppSpacings.md),
                buildTitle(context, 'Account'),
                const SizedBox(height: AppSpacings.md),
                buildButton(
                  context: context,
                  string: 'Delete account',
                  icon: Iconsax.trash,
                  color: Theme.of(context).colorScheme.error,
                  onPressed: () {},
                ),
              ],
            );
          }

          return const Center(child: Text('Unknown state.'));
        },
      ),
    );
  }

  void _updatePreferences(
    BuildContext context, {
    required bool notifications,
    required bool darkMode,
    required bool downloadWithWifi,
  }) {
    context.read<AppUserStorageCubit>().saveUserPreferences(
      notifications,
      darkMode,
      downloadWithWifi,
    );
  }

  Widget buildTitle(BuildContext context, String string) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Text(string, style: Theme.of(context).textTheme.titleSmall),
    );
  }

  Widget buildSwitchButton({
    required BuildContext context,
    required String string,
    required IconData icon,
    required bool isSwitched,
    required Function(bool) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacings.md),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          vertical: AppSpacings.md,
          horizontal: AppSpacings.lg,
        ),
        tileColor: Theme.of(
          context,
        ).colorScheme.secondary.withAlpha((0.1 * 255).toInt()),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(string, style: Theme.of(context).textTheme.bodyLarge),
        iconColor: AppColors.greenText,
        leading: Icon(icon),
        trailing: Transform.scale(
          scale: 0.8,
          child: CupertinoSwitch(
            value: isSwitched,
            onChanged: onChanged,
            activeTrackColor: AppColors.purpleAccent,
          ),
        ),
        onTap: () => onChanged(!isSwitched),
      ),
    );
  }

  Widget buildButton({
    required BuildContext context,
    required String string,
    required IconData icon,
    required VoidCallback onPressed,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacings.md),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          vertical: AppSpacings.md,
          horizontal: AppSpacings.lg,
        ),
        tileColor: color == null
            ? Theme.of(
                context,
              ).colorScheme.secondary.withAlpha((0.1 * 255).toInt())
            : color.withAlpha(25),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(
          string,
          style: TextStyle(
            color: color ?? Theme.of(context).colorScheme.inverseSurface,
          ),
        ),
        iconColor: color ?? AppColors.greenText,
        leading: Icon(icon),
        onTap: onPressed,
      ),
    );
  }
}
