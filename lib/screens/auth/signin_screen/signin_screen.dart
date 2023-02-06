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
        // title: const Text("LYNX"),
        title: Image.asset('asset/images/placeholder.png'),
        backgroundColor: Color(0x00000000),
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Text(
              "LYNX",
              style: TextStyle(fontSize: 40),
            ),
            // TODO: Put dummy image here
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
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
            Align(
              alignment: Alignment.bottomCenter,
              child: OutlinedButton(
                onPressed: () {
                  // TODO: API call to load the user's details
                  // TODO: Then navigate to the user's home screen
                },
                child: const Text("Sign In"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
