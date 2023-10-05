import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lynx/blocs/register/register_bloc.dart';
import 'package:lynx/widgets/widgets.dart';

class RegisterBirthday extends StatefulWidget {
  const RegisterBirthday({super.key});
  static const String routeName = '/registerBirthday';

  @override
  State<RegisterBirthday> createState() => _RegisterBirthdayState();
}

class _RegisterBirthdayState extends State<RegisterBirthday> {
  final TextEditingController birthController = TextEditingController();

  void updateBirthday(BuildContext context, String value) {
    context.read<RegisterBloc>().add(ContinueRegistration(
        user: (BlocProvider.of<RegisterBloc>(context).state as RegisterLoaded)
            .user
            .copyWith(birthday: value)));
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
              "Birthday",
              style: TextStyle(
                fontSize: textSize / 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2 * margin),
            // TODO: Make scroll_input.dart widget
            RestrictedInput(
              length: 8,
              onChanged: (value) => updateBirthday(context, value),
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
