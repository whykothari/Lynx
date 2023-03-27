import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);
  static const String routeName = '/getStarted';

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) {
          AuthState state = BlocProvider.of<AuthCubit>(context).state;
          print(state);

          return state is AuthLoggedOutState
              ? const SplashScreen()
              : state is AuthInitialState
                  ? const SplashScreen()
                  : state is AuthNewUserRegistrationState
                      ? const RegisterName()
                      : state is AuthLoggedInState
                          ? const BottomNav()
                          : const Center(child: CircularProgressIndicator());
        },
      );

  // void navigate(){
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Color(0xFFD7CCB5),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding:
                  EdgeInsets.only(top: MediaQuery.of(context).size.height / 8),
              child: Image.asset('assets/images/logo_and_name_white.png'),
            ),
            SizedBox(height: screenHeight / 10),
            Button(
              () => {
                Navigator.of(context).pushNamed(
                  LoginScreen.routeName,
                  // context,
                  // MaterialPageRoute(
                  //   builder: (context) =>
                  //       BlocProvider.of<AuthCubit>(context).state
                  //               is AuthLoggedOutState
                  //           ? LoginScreen()
                  //           : HomeScreen(),
                  // StreamBuilder(
                  //   stream: FirebaseAuth.instance.authStateChanges(),
                  //   builder: (context, snapshot) {
                  //     if (snapshot.hasData) {
                  //       return const CreateProfile();
                  //     } else {
                  //       return const RegisterScreen();
                  //     }
                  //   },
                  // ),
                  // ),
                ),
              },
              "GET STARTED",
            ),
            // Button(
            //     () => RepositoryProvider.of<AuthRepository>(context).signOut(),
            //     "Sign Out"),
            // Expanded(
            //   child: Align(
            //     alignment: Alignment.bottomCenter,
            //     child: OutlinedButton(
            //       onPressed: () {
            //         Navigator.push(
            //           context,
            //           MaterialPageRoute(
            //               builder: (context) => const RegisterScreen()),
            //         );
            //       },
            //       child: const Text("Get Started"),
            //     ),
            //   ),
            // ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
