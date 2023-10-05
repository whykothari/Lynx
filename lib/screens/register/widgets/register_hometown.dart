import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';

import 'package:lynx/widgets/widgets.dart';

class RegisterHometown extends StatefulWidget {
  const RegisterHometown({super.key});
  static const String routeName = '/registerHometown';

  @override
  State<RegisterHometown> createState() => _RegisterHometownState();
}

class _RegisterHometownState extends State<RegisterHometown> {
  void updateHometown(BuildContext context, String value) {
    context.read<RegisterBloc>().add(ContinueRegistration(
        user: (BlocProvider.of<RegisterBloc>(context).state as RegisterLoaded)
            .user
            .copyWith(hometown: value)));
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
              "Hometown",
              style: TextStyle(
                fontSize: textSize / 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2 * margin),
            TextInput(
              inputLabel: "Enter your Hometown",
              onChanged: (value) => updateHometown(context, value),
            ),
            SizedBox(
              height: screenHeight / 10,
              width: screenWidth / 1.2,
              child: Text(
                "Your age will be public.",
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
