import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/auth/auth_bloc.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

class SplashScreen extends StatelessWidget {
  // const SplashScreen({Key? key}) : super(key: key);
  static const String routeName = '/splash';

  const SplashScreen({super.key});

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const SplashScreen(),
        // {
        //   AuthState state = BlocProvider.of<AuthCubit>(context).state;
        //   print(state);

        //   return state is AuthLoggedOutState ||
        //           state is AuthInitialState ||
        //           state is AuthLoadingState
        //       ? const SplashScreen()
        //       : state is AuthNewUserRegistrationState
        //           ? const RegisterName()
        //           : state is AuthLoggedInState
        //               ? const BottomNav()
        //               : const Center(child: CircularProgressIndicator());
        // },
      );

  // void navigate(){
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return WillPopScope(
      onWillPop: () async => false,
      child: BlocListener<AuthBloc, AuthState>(
        listenWhen: (previos, current) {
          return previos.authUser != current.authUser ||
              current.authUser == null;
        },
        listener: (context, state) {
          if (state.status == AuthStatus.unauthenticated) {
            Timer(
              const Duration(seconds: 1),
              () => Navigator.of(context).pushNamed(LoginScreen.routeName),
            );
          } else if (state.status == AuthStatus.authenticated) {
            Timer(
              const Duration(seconds: 1),
              () => Navigator.of(context).pushNamed(BottomNav.routeName),
            );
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
                // Button(
                //   () => {
                //     Navigator.of(context).pushNamed(
                //       LoginScreen.routeName,
                //       //       // context,
                //       //       // MaterialPageRoute(
                //       //       //   builder: (context) =>
                //       //       //       BlocProvider.of<AuthCubit>(context).state
                //       //       //               is AuthLoggedOutState
                //       //       //           ? LoginScreen()
                //       //       //           : HomeScreen(),
                //       //       // StreamBuilder(
                //       //       //   stream: FirebaseAuth.instance.authStateChanges(),
                //       //       //   builder: (context, snapshot) {
                //       //       //     if (snapshot.hasData) {
                //       //       //       return const CreateProfile();
                //       //       //     } else {
                //       //       //       return const RegisterScreen();
                //       //       //     }
                //       //       //   },
                //       //       // ),
                //       //       // ),
                //     ),
                //   },
                //   "GET STARTED",
                // ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
