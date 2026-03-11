import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/pages/auth_gate.dart';
import 'package:growth_sprout_e_learning_app/firebase_options.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/network_cubits/network_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/theme/theme_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/achievements/achievements_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/onboarding/onboarding.dart';
import 'package:growth_sprout_e_learning_app/service_locator.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/themes/app_themes.dart';
import 'feature/authentication/data/firebase_auth_repo.dart';
import 'feature/authentication/presentation/cubits/auth_cubit.dart';
import 'presentation/shared_widgets/others/no_internet_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await dotenv.load(fileName: ".env");
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );
  setUpServiceLocator();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(
          create: (_) => AuthCubit(authRepo: FirebaseAuthRepo())..authCheck(),
        ),
        BlocProvider(create: (_) => NetworkCubit()),
      ],
      child: GrowthSprout(),
    ),
  );
}

class GrowthSprout extends StatelessWidget {
  const GrowthSprout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: state.themeMode,
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          home: AuthGate(),
        );
      },
    );
  }
}
