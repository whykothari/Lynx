import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart' as auth_cubit;
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/auth/login/phone_number_screen.dart';
import 'package:lynx/screens/screens.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const String routeName = '/login';

  static Route route() {
    return MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) {
        // print(context.read<AuthBloc>().state.status);
        // return BlocProvider.of<AuthBloc>(context).state.status ==
        //         AuthStatus.unauthenticated
        //     ? const LoginScreen()
        //     : const BottomNav();
        return const LoginScreen();
      },
    );
  }

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController numberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            context.read<AuthCubit>().initialState();
            Navigator.of(context).pop();
          },
        ),
        centerTitle: true,
        title: SizedBox(
          height: screenHeight / 15,
          child: Image.asset(
            'assets/images/logo_black.png',
            fit: BoxFit.fitHeight,
          ),
        ),
        backgroundColor: const Color(0x00000000),
        elevation: 0,
      ),
      body: BlocConsumer<AuthCubit, auth_cubit.AuthState>(
        listener: (context, state) {
          if (state is auth_cubit.AuthErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Authentication Failure'),
              ),
            );
          }
        },
        builder: (context, state) {
          print("Login Screen");
          print(state);
          if (state is AuthInitialState) {
            return PhoneNumberScreen();
          } else if (state is AuthCodeSentState) {
            return const CodeScreen();
          } else if (BlocProvider.of<AuthBloc>(context).state.status ==
              AuthStatus.authenticated) {
            if (state is AuthNewUserRegistrationState) {
              Timer(
                  const Duration(seconds: 1),
                  () => Future.delayed(
                      Duration.zero,
                      () => Navigator.of(context)
                          .pushReplacementNamed(Register.routeName)));
            } else if (state is AuthLoggedInState) {
              // TODO: move to listener
              context.read<ProfileBloc>().add(LoadProfile(
                  userId: context.read<AuthBloc>().state.authUser!.uid));
              context.read<GroupBloc>().add(LoadGroup(
                  groupId: context.read<AuthBloc>().state.user?.groupId));
              Timer(
                  const Duration(seconds: 1),
                  () => Future.delayed(
                      Duration.zero,
                      () => Navigator.of(context)
                          .pushReplacementNamed(BottomNav.routeName)));
            }
          }
          // else if (state is AuthLoadingState) {
          return const Center(
            child: CircularProgressIndicator(),
          );
          // }
        },
      ),
    );
  }
}
