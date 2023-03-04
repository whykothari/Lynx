import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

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
                  ? RegisterName()
                  // ? RegisterBirthday()
                  : HomeScreen();
        },
      );

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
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
          ],
        ),
      ),
    );
  }
}
