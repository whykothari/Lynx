import 'package:flutter/material.dart';

import 'package:lynx/widgets/text_input.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lynx'),
      ),
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(10),
            child: Column(
              children: [
                TextInput("Enter your phone number", phoneController),

                //TODO: create pop-up for verification code
                TextInput("Enter your phone number", codeController),

                //TODO: onPressed: forgot password screen
                TextButton(
                  onPressed: () => {},
                  child: const Text("Forgot password"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
