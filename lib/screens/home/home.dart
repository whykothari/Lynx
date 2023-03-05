import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';

import '../../widgets/bottom_nav.dart';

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
                ? const CreateProfile()
                : const HomeScreen();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        // title: const Text("LYNX"),
        title: Container(
          width: 50,
          child: Image.asset('assets/images/logo.png'),
        ),
        backgroundColor: const Color(0x00000000),
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 100),
              child: Image.asset('assets/images/placeholder.png'),
            ),
            const Expanded(
              child: Align(
                // alignment: Alignment.bottomCenter,
                child: Text(
                  "Home Screen",
                  // TODO: fontSize should be proportional to screen size
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const Expanded(
              child: Align(
                // alignment: Alignment.bottomCenter,
                child:
                    Text("LYNX creates in person connections between groups."),
              ),
            ),
            // // const Text("LYNX creates in person connections between groups."),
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
