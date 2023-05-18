import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const String routeName = '/login';

  static Route route() {
    return MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) {
          print(BlocProvider.of<AuthCubit>(context).state);
          return const LoginScreen();
        });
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

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        print(state);
        if (state is AuthLoggedOutState) {
          Navigator.of(context).pushNamedAndRemoveUntil(LoginScreen.routeName,
              ModalRoute.withName(SplashScreen.routeName));
        } else if (state is AuthCodeSentState) {
          Navigator.of(context).pushNamed(CodeScreen.routeName);
        } else if (state is AuthNewUserRegistrationState) {
          Navigator.of(context).pushNamed(RegisterName.routeName);
          // Navigator.of(context).pushNamed(RegisterBirthday.routeName);
        } else if (state is AuthLoggedInState) {
          // Navigator.of(context)
          //     .pushNamedAndRemoveUntil(HomeScreen.routeName, (route) => false);
          Navigator.of(context)
              .pushNamedAndRemoveUntil(BottomNav.routeName, (route) => false);
        }
      },
      builder: (context, state) {
        // return BlocBuilder<AuthCubit, AuthState>(
        //   builder: (context, state) {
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
          body: SafeArea(
            child: Center(
              child: Column(
                children: [
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  Text(
                    "Phone Number",
                    style: TextStyle(
                      fontSize: textSize / 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  TextInput(
                    inputLabel: "Enter your phone number",
                    textEditController: numberController,
                  ),
                  SizedBox(height: margin),
                  SizedBox(
                    height: screenHeight / 10,
                    width: screenWidth / 1.2,
                    child: Text(
                      "We will send you a text with a verification code. Message and data rates may apply.",
                      style: TextStyle(
                        fontSize: textSize / 60,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Button(
                    () => BlocProvider.of<AuthCubit>(context)
                        .sendCode(numberController.text),
                    "SEND CODE",
                  ),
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
                ],
              ),
            ),
          ),
        );
      },
    );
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
}
