import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart' as blocs;
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';

class SplashScreen extends StatelessWidget {
  static const String routeName = '/splash';

  const SplashScreen({super.key});

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const SplashScreen(),
      );

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return WillPopScope(
      onWillPop: () async => false,
      child: BlocListener<blocs.AuthBloc, blocs.AuthState>(
        listenWhen: (previos, current) {
          return previos.authUser != current.authUser ||
              current.authUser == null;
        },
        listener: (context, state) {
          if (state.status == blocs.AuthStatus.unauthenticated) {
            Timer(
              const Duration(seconds: 1),
              () => Future.delayed(Duration.zero,
                  () => Navigator.of(context).pushNamed(LoginScreen.routeName)),
              // () => Navigator.of(context).pushNamed(LoginScreen.routeName),
            );
          } else if (state.status == blocs.AuthStatus.authenticated) {
            if (BlocProvider.of<AuthCubit>(context).state
                is AuthNewUserRegistrationState) {
              Timer(
                const Duration(seconds: 1),
                () => Future.delayed(Duration.zero,
                    () => Navigator.of(context).pushNamed(Register.routeName)),
              );
            } else {
              context.read<ProfileBloc>().add(LoadProfile(
                  userId: context.read<AuthBloc>().state.authUser!.uid));
              context.read<GroupBloc>().add(LoadGroup(
                  groupId: context.read<AuthBloc>().state.user != null
                      ? context.read<AuthBloc>().state.user!.groupId
                      : null));
              Timer(
                const Duration(seconds: 1),
                () => Future.delayed(Duration.zero,
                    () => Navigator.of(context).pushNamed(BottomNav.routeName)),
                // () => Navigator.of(context).pushNamed(BottomNav.routeName),
              );
            }
          }
        },
        child: Scaffold(
          backgroundColor: const Color(0xFFD7CCB5),
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height / 8),
                  child: Image.asset('assets/images/logo_and_name_white.png'),
                ),
                SizedBox(height: screenHeight / 10),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
