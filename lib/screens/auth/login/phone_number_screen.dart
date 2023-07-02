import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

class PhoneNumberScreen extends StatelessWidget {
  PhoneNumberScreen({super.key});

  final TextEditingController numberController = TextEditingController();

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
          ],
        ),
      ),
    );
  }
}
