import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/button.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({Key? key}) : super(key: key);
  static const String routeName = '/getStarted';

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) {
          print(BlocProvider.of<AuthCubit>(context).state);

          return BlocProvider.of<AuthCubit>(context).state is AuthLoggedOutState
              ? GetStartedScreen()
              : BlocProvider.of<AuthCubit>(context).state
                      is AuthNewUserRegistrationState
                  ? CreateProfile()
                  : HomeScreen();
        },
      );

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  // void navigate(){
  // }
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
        backgroundColor: Color(0x00000000),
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
                  "Group meetups. Simplified.",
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
                "Get Started"),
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
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
