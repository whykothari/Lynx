import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/register/register_bloc.dart';

import 'package:lynx/widgets/text_input.dart';

class RegisterName extends StatefulWidget {
  const RegisterName({super.key});
  static const String routeName = '/registerName';

  @override
  State<RegisterName> createState() => _RegisterNameState();
}

class _RegisterNameState extends State<RegisterName> {
  void updateName(String value) {
    context.read<RegisterBloc>().add(ContinueRegistration(
        user: (BlocProvider.of<RegisterBloc>(context).state as RegisterLoaded)
            .user
            .copyWith(name: value)));
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            SizedBox(height: 5 * margin),
            Text(
              "First Name",
              style: TextStyle(
                fontSize: textSize / 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2 * margin),
            TextInput(
              inputLabel: "Enter your name",
              onChanged: (value) => updateName(value),
            ),
            SizedBox(
              height: screenHeight / 10,
              width: screenWidth / 1.2,
              child: Text(
                "This is how your name will appear on Lynx.",
                style: TextStyle(
                  fontSize: textSize / 60,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
