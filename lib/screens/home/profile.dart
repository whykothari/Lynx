import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  static const String routeName = '/profile';

  static Route route() => MaterialPageRoute(
        settings: RouteSettings(name: routeName),
        builder: (context) =>
            BlocProvider.of<AuthCubit>(context).state is AuthLoggedOutState
                ? GetStartedScreen()
                : ProfileScreen(),
      );

  @override
  Widget build(BuildContext context) {
    // return BlocListener<AuthCubit, AuthState>(
    //     listenWhen: (previous, current) => current is! AuthLoggedInState,
    //     listener: (context, state) {
    //       if (state is AuthLoggedOutState) {
    //         Navigator.of(context).pushReplacementNamed(GetStartedScreen.routeName);
    //       } else if (state is AuthCodeSentState) {
    //         Navigator.of(context).pushReplacementNamed(CodeScreen.routeName);
    //       }
    //     },
    // child:
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        // title: const Text("LYNX"),
        title: Container(
          child: Image.asset('assets/images/logo.png'),
          width: 50,
        ),
        backgroundColor: Color(0x00000000),
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.only(top: 100),
              child: Image.asset('assets/images/placeholder.png'),
            ),
            const Expanded(
              child: Align(
                // alignment: Alignment.bottomCenter,
                child: Text(
                  "Profile Screen",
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
            // const Text("LYNX creates in person connections between groups."),
            Button(
                () => {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              BlocProvider.of<AuthCubit>(context).state
                                      is AuthLoggedOutState
                                  ? LoginScreen()
                                  : HomeScreen(),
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
                        ),
                      ),
                    },
                "Profile"),
            Button(
                () => BlocProvider.of<AuthCubit>(context).signOut().then(
                      (ctx) => Navigator.of(context).pushNamedAndRemoveUntil(
                          GetStartedScreen.routeName, (route) => false),
                    ),
                "Sign Out"),
            Button(
                () => Navigator.of(context).pushNamedAndRemoveUntil(
                    HomeScreen.routeName, (route) => false),
                "Next"),
            Button(() => Navigator.of(context).pop(), "Back"),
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
            SizedBox(height: 50),
          ],
        ),
      ),
      // ),
    );
  }
}
