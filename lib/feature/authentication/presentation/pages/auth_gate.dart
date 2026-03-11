import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_cubit.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_state.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/pages/auth_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/cubits/network_cubits/network_cubit.dart';
import 'package:growth_sprout_e_learning_app/presentation/pages/home_scaffold_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/others/loading_page.dart';
import 'package:growth_sprout_e_learning_app/presentation/shared_widgets/others/no_internet_page.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late NetworkCubit networkCubit;
  @override
  void initState() {
    networkCubit = context.read<NetworkCubit>();
    networkCubit.checkConnection();
    networkCubit.trackConnectivityChange();
    super.initState();
  }

  @override
  void dispose() {
    // networkCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NetworkCubit, NetworkStatus>(
      builder: (context, networkState) {
        // if (networkState.status == ConnectivityStatus.disconnected) {
        //   return const NoInternetPage();
        // }

        return BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            if (state is AuthCheckLoading) {
              return LoadingPage(text: 'Loading your data...');
            }
            if (state is Authenticated) {
              return HomeScaffoldPage();
            }
            return AuthPage();
          },
        );
      },
    );
  }
}
