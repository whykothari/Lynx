import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/auth/auth_bloc.dart';
import 'package:lynx/cubits/signin/signin_cubit.dart';
import 'package:lynx/screens/auth/register/get_started_screen.dart';

import '../profile/profile_screen.dart';
import 'package:lynx/widgets/text_input.dart';
import 'package:lynx/widgets/button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  static const String routeName = '/register';

  static Route route() {
    return MaterialPageRoute(
        settings: RouteSettings(name: routeName),
        builder: (context) {
          print(BlocProvider.of<AuthBloc>(context).state.status);
          return RegisterScreen();
        });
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
    return BlocBuilder<SigninCubit, SigninState>(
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
                      onChanged: (value) {
                        context.read<SigninCubit>().numberChanged(value);
                        print(value);
                      }),
                  TextInput(
                      inputLabel: "Enter the 6 digit code we texted you",
                      onChanged: (value) {
                        context
                            .read<SigninCubit>()
                            .verificationCodeChanged(value);
                        print(value);
                      }),
                  SizedBox(height: 100),
                  Button(context.read<SigninCubit>().sendCode, "Send Code"),
                  Button(() async {
                    try {
                      print("Here");
                      await context.read<SigninCubit>().signIn();
                      if (BlocProvider.of<AuthBloc>(context).state.status ==
                          AuthStatus.authenticated) {
                        print("Here");
                        (value) => Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/createProfile',
                            ModalRoute.withName('/getStarted'));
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

  _verifyPhone() async {
    if (numberController.text.isNotEmpty) {
      await FirebaseAuth.instance.verifyPhoneNumber(
          phoneNumber: '+1${numberController.text}',
          verificationCompleted: (PhoneAuthCredential credential) async {
            await FirebaseAuth.instance
                .signInWithCredential(credential)
                .then((value) async {
              if (value.user != null) {
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const CreateProfile()),
                    (route) => false);
              }
            });
          },
          verificationFailed: (FirebaseAuthException e) {
            print(e.message);
          },
          codeSent: (String? verficationID, int? resendToken) {
            setState(() {
              _verificationCode = verficationID;
            });
          },
          codeAutoRetrievalTimeout: (String verificationID) {
            setState(() {
              _verificationCode = verificationID;
            });
          },
          timeout: Duration(seconds: 120));
    }
  }
}
