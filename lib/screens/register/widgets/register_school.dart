import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lynx/blocs/register/register_bloc.dart';

import 'package:lynx/widgets/widgets.dart';

class RegisterSchool extends StatefulWidget {
  const RegisterSchool({super.key});
  static const String routeName = '/registerSchool';

  @override
  State<RegisterSchool> createState() => _RegisterSchoolState();
}

class _RegisterSchoolState extends State<RegisterSchool> {
  final TextEditingController schoolController = TextEditingController();

  void updateSchool(BuildContext context, String value) {
    context.read<RegisterBloc>().add(ContinueRegistration(
        user: (BlocProvider.of<RegisterBloc>(context).state as RegisterLoaded)
            .user
            .copyWith(school: value)));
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
              "School",
              style: TextStyle(
                fontSize: textSize / 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2 * margin),
            // TODO: Make scroll_input.dart widget
            TextInput(
              inputLabel: "Enter your school",
              onChanged: (value) => updateSchool(context, value),
            ),
            // RestrictedInput(length: 8, textEditController: schoolController,),

            SizedBox(
              height: screenHeight / 10,
              width: screenWidth / 1.2,
              child: Text(
                "Your school will appear on Lynx. (optional)",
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
