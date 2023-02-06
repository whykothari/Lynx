import 'package:flutter/material.dart';
import 'package:lynx/screens/auth/profile/profile_screen.dart';

import 'package:lynx/widgets/text_input.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController codeConfirmController = TextEditingController();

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
        child: Center(
          child: Column(
            children: [
              Column(
                children: const [
                  Text(
                    "Welcome to LYNX",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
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
              TextInput("Enter your name", nameController),
              TextInput("Enter your phone number", numberController),
              TextInput("Enter the 6 digit code we texted you",
                  codeConfirmController),
              Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const CreateProfile()),
                      );
                    },
                    child: const Text("Register"),
                  ),
                ),
              ),
              const Text("Already have an account? Sign In"),
            ],
          ),
        ),
      ),
    );
  }
}
