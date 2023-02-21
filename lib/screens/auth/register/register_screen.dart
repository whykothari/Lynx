import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';

import 'package:lynx/widgets/text_input.dart';
import 'package:lynx/widgets/button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  static const String routeName = '/register';

  static Route route() {
    return MaterialPageRoute(
      settings: RouteSettings(name: routeName),
      builder: (context) => RegisterScreen(),
    );
  }

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  String? _verificationCode;
  final TextEditingController numberController = TextEditingController();
  final TextEditingController codeConfirmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (BlocProvider.of<AuthCubit>(context).state is AuthLoggedInState) {
          Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
        } else if (BlocProvider.of<AuthCubit>(context).state
            is AuthLoggedOutState) {
          Navigator.of(context).pushReplacementNamed(RegisterScreen.routeName);
        }
      },
      builder: (context, state) {
        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.of(context).pop(),
            ),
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
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: 50),
                  Column(
                    children: const [
                      Text(
                        "Welcome to LYNX",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        // TODO: This should be proportionate to the screen size.
                        height: 20,
                      ),
                      Text(
                        "Here to help you meet new people",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  TextInput(
                      inputLabel: "Enter your name",
                      textEditController: nameController),
                  TextInput(
                      inputLabel: "Enter your phone number",
                      textEditController: numberController),
                  TextInput(
                      inputLabel: "Enter the 6 digit code we texted you",
                      textEditController: codeConfirmController),
                  SizedBox(height: 100),
                  Button(
                      () => BlocProvider.of<AuthCubit>(context)
                          .sendCode(numberController.text),
                      "Send Code"),
                  Button(() async {
                    try {
                      BlocProvider.of<AuthCubit>(context)
                          .verifyCode(codeConfirmController.text);
                      if (context.read<AuthCubit>().state
                          is AuthLoggedInState) {
                        Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/createProfile',
                            ModalRoute.withName('/createProfile'));
                      }
                    } catch (e) {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text(e.toString())));
                    }
                  },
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
                      "Register"),
                  // Expanded(
                  //   child: Align(
                  //     alignment: Alignment.bottomCenter,
                  //     child: OutlinedButton(
                  //       onPressed: () {
                  //         Navigator.push(
                  //           context,
                  //           MaterialPageRoute(
                  //               builder: (context) => const CreateProfile()),
                  //         );
                  //       },
                  //       child: const Text("Register"),
                  //     ),
                  //   ),
                  // ),
                  // const Text("Already have an account? Sign In"),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have an account?"),
                      TextButton(
                        onPressed: () => {},
                        child: const Text("Forgot password"),
                      ),
                    ],
                  ),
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
