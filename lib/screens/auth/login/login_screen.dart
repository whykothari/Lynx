import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart' as auth_cubit;
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/auth/login/phone_number_screen.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const String routeName = '/login';

  static Route route() {
    return MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) {
        print(BlocProvider.of<AuthBloc>(context).state.status);
        return BlocProvider.of<AuthBloc>(context).state.status ==
                AuthStatus.unauthenticated
            ? const LoginScreen()
            : const BottomNav();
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
    final screenWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;

    // return BlocConsumer<AuthCubit, AuthState>(
    //   listener: (context, state) {
    //     print(state);
    //     if (state is AuthLoggedOutState) {
    //       Navigator.of(context).pushNamedAndRemoveUntil(LoginScreen.routeName,
    //           ModalRoute.withName(SplashScreen.routeName));
    //     } else if (state is AuthCodeSentState) {
    //       Navigator.of(context).pushNamed(CodeScreen.routeName);
    //     } else if (state is AuthNewUserRegistrationState) {
    //       Navigator.of(context).pushNamed(RegisterName.routeName);
    //       // Navigator.of(context).pushNamed(RegisterBirthday.routeName);
    //     } else if (state is AuthLoggedInState) {
    //       // Navigator.of(context)
    //       //     .pushNamedAndRemoveUntil(HomeScreen.routeName, (route) => false);
    //       Navigator.of(context)
    //           .pushNamedAndRemoveUntil(BottomNav.routeName, (route) => false);
    //     }
    //   },
    //   builder: (context, state) {
    //     // return BlocBuilder<AuthCubit, AuthState>(
    //     //   builder: (context, state) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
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
          print(state);
          if (state is AuthLoadingState) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is AuthCodeSentState) {
            return CodeScreen();
            // Navigator.of(context).pushNamed(CodeScreen.routeName);
          } else if (state is AuthNewUserRegistrationState) {
            Navigator.of(context).pushNamed(RegisterName.routeName);
          } else if (state is AuthLoggedInState) {
            Navigator.of(context).pushReplacementNamed(BottomNav.routeName);
          }
          return PhoneNumberScreen();
          // Button(
          //     () => BlocProvider.of<AuthCubit>(context)
          //         .verifyCode(codeConfirmController.text),
          //     "Sign In"),
          // async {
          //   try {
          //     context.read<AuthCubit>().signIn();
          //     if (context.read<AuthBloc>().state.status ==
          //         AuthStatus.authenticated) {
          //       Navigator.pushNamedAndRemoveUntil(
          //           context,
          //           '/createProfile',
          //           ModalRoute.withName('/createProfile'));
          //     }
          //   } catch (e) {
          //     ScaffoldMessenger.of(context).showSnackBar(
          //         SnackBar(content: Text(e.toString())));
          //   }
          // },
          // () async {
          //   if (codeConfirmController.text.isNotEmpty) {
          //     try {
          //       await FirebaseAuth.instance
          //           .signInWithCredential(PhoneAuthProvider.credential(
          //               verificationId: _verificationCode!,
          //               smsCode: codeConfirmController.text))
          //           .then((value) async {
          //         if (value.user != null) {
          //           Navigator.pushReplacement(
          //             context,
          //             MaterialPageRoute(
          //                 builder: (context) => const CreateProfile()),
          //           );
          //         }
          //       });
          //     } catch (e) {
          //       ScaffoldMessenger.of(context).showSnackBar(
          //           SnackBar(content: Text(e.toString())));
          //     }
          //   }
          // "Login"),
        },
      ),
    );
  }
}

//   _verifyPhone() async {
//     if (numberController.text.isNotEmpty) {
//       await FirebaseAuth.instance.verifyPhoneNumber(
//           phoneNumber: '+1${numberController.text}',
//           verificationCompleted: (PhoneAuthCredential credential) async {
//             await FirebaseAuth.instance
//                 .signInWithCredential(credential)
//                 .then((value) async {
//               if (value.user != null) {
//                 Navigator.pushAndRemoveUntil(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) => const CreateProfile()),
//                     (route) => false);
//               }
//             });
//           },
//           verificationFailed: (FirebaseAuthException e) {
//             print(e.message);
//           },
//           codeSent: (String? verficationID, int? resendToken) {
//             setState(() {
//               _verificationCode = verficationID;
//             });
//           },
//           codeAutoRetrievalTimeout: (String verificationID) {
//             setState(() {
//               _verificationCode = verificationID;
//             });
//           },
//           timeout: Duration(seconds: 120));
//     }
//   }
