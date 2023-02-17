import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/auth/auth_bloc.dart';
import 'package:lynx/cubits/signin/signin_cubit.dart';
import 'package:lynx/repositories/auth/auth_repository.dart';
import 'package:lynx/screens/auth/register/register_screen.dart';
import 'package:lynx/widgets/button.dart';

import '../profile/profile_screen.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({Key? key}) : super(key: key);
  static const String routeName = '/getStarted';

  static Route route() {
    return MaterialPageRoute(
        settings: RouteSettings(name: routeName),
        builder: (context) {
          print(BlocProvider.of<AuthBloc>(context).state.status);
          return BlocProvider.of<AuthBloc>(context).state.status !=
                  AuthStatus.authenticated
              ? RegisterScreen()
              : GetStartedScreen();
        });
  }

  @override
  _GetStartedScreenState createState() => _GetStartedScreenState();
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
              margin: EdgeInsets.only(top: 100),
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
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              BlocProvider.of<AuthBloc>(context).state.status ==
                                      AuthStatus.unauthenticated
                                  ? RegisterScreen()
                                  : CreateProfile(),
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
                "Get Started"),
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
