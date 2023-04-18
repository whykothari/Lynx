import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/flip_squares.dart';
import 'package:lynx/widgets/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home';

  static Route route() {
    return MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) {
        print(BlocProvider.of<AuthCubit>(context).state);

        return BlocProvider.of<AuthCubit>(context).state is AuthLoggedOutState
            ? const SplashScreen()
            : BlocProvider.of<AuthCubit>(context).state
                    is AuthNewUserRegistrationState
                ? const RegisterName()
                : const BottomNav();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        title: SizedBox(
          height: screenHeight / 15,
          child: Image.asset(
            'assets/images/logo_black.png',
            fit: BoxFit.fitHeight,
          ),
        ),
        backgroundColor: Color(0xFFA89686),
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: screenWidth / 2,
                  height: screenWidth / 2,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(20.0),
                    color: Colors.amber,
                  ),
                ),
                Container(
                  width: screenWidth / 2,
                  height: screenWidth / 2,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(20.0),
                    color: Colors.amber,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  width: screenWidth / 2,
                  height: screenWidth / 2,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(20.0),
                    color: Colors.amber,
                  ),
                ),
                FlippableSquare(frontColor: Colors.blue, backColor: Colors.red)
                // Container(
                //   width: screenWidth / 2,
                //   height: screenWidth / 2,
                //   decoration: BoxDecoration(
                //     shape: BoxShape.rectangle,
                //     borderRadius: BorderRadius.circular(20.0),
                //     color: Colors.amber,
                //   ),
                // ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward, color: Colors.black),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            // const Text("LYNX creates in person connections between groups."),
            // Button(
            //     () => {
            //           Navigator.push(
            //             context,
            //             MaterialPageRoute(
            //               builder: (context) =>
            //                   BlocProvider.of<AuthCubit>(context).state
            //                           is AuthLoggedOutState
            //                       ? const SplashScreen()
            //                       : const BottomNav(),
            //               // StreamBuilder(
            //               //   stream: FirebaseAuth.instance.authStateChanges(),
            //               //   builder: (context, snapshot) {
            //               //     if (snapshot.hasData) {
            //               //       return const CreateProfile();
            //               //     } else {
            //               //       return const RegisterScreen();
            //               //     }
            //               //   },
            //               // ),
            //             ),
            //           ),
            //         },
            //     "Home"),
            // Button(() => BlocProvider.of<AuthCubit>(context).signOut(),
            // Button(() => FirebaseAuth.instance.signOut(), "Sign Out"),
            // Button(
            //     () => Navigator.of(context)
            //         .pushNamed(NotificationsScreen.routeName),
            //     "Next"),
            // Button(
            //     () =>
            //         Navigator.of(context).pop(),
            //     "Back"),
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
            // const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
