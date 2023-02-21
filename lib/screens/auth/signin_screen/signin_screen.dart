import 'package:flutter/material.dart';

import 'package:lynx/widgets/text_input.dart';
import 'package:lynx/widgets/button.dart';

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
        child: Column(
          children: [
            SizedBox(height: 50),
            const Text(
              "LYNX",
              style: TextStyle(fontSize: 40),
            ),
            // TODO: Put dummy image here
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  TextInput(
                      inputLabel: "Enter your phone number",
                      textEditController: phoneController),
                  //TODO: create pop-up for verification code
                  TextInput(
                      inputLabel: "Enter your phone number",
                      textEditController: codeController),
                  //TODO: onPressed: forgot password screen
                ],
              ),
            ),
            Button(
                // TODO: API call to register the user profile
                // TODO: Then navigate to the user's home screen
                () => {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignIn(),
                        ),
                      ),
                    },
                "Get Started"),
            TextButton(
              onPressed: () => {},
              child: const Text("Forgot password"),
            ),
            SizedBox(height: 50),
            // Align(
            //   alignment: Alignment.bottomCenter,
            //   child: OutlinedButton(
            //     onPressed: () {
            //       // TODO: API call to load the user's details
            //       // TODO: Then navigate to the user's home screen
            //     },
            //     child: const Text("Sign In"),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
