import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/bottom_nav.dart';

import 'package:lynx/widgets/text_input.dart';
import 'package:lynx/widgets/button.dart';

class CodeScreen extends StatefulWidget {
  const CodeScreen({super.key});

  static const String routeName = '/code';

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const CodeScreen(),
      );

  @override
  State<CodeScreen> createState() => _CodeScreenState();
}

class _CodeScreenState extends State<CodeScreen> {
  final TextEditingController codeConfirmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthLoggedOutState) {
          Navigator.of(context).pushReplacementNamed(LoginScreen.routeName);
        } else if (state is AuthCodeSentState) {
          Navigator.of(context).pushReplacementNamed(CodeScreen.routeName);
        } else if (state is AuthNewUserRegistrationState) {
          Navigator.of(context).pushReplacementNamed(CreateProfile.routeName);
        } else if (state is AuthLoggedInState) {
          Navigator.of(context).pushReplacementNamed(BottomNav.routeName);
        }
      },
      builder: (context, state) {
        return BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            return Scaffold(
              extendBodyBehindAppBar: true,
              appBar: AppBar(
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                // title: const Text("LYNX"),
                title: Container(
                  child: Image.asset('assets/images/logo.png'),
                ),
                backgroundColor: const Color(0x00000000),
                elevation: 0,
                centerTitle: true,
              ),
              body: SafeArea(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const SizedBox(height: 50),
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
                          inputLabel: "Enter the 6 digit code we texted you",
                          textEditController: codeConfirmController),
                      const SizedBox(height: 100),
                      Button(
                          () => BlocProvider.of<AuthCubit>(context)
                              .verifyCode(codeConfirmController.text),
                          "Sign In"),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
