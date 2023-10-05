import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lynx/widgets/widgets.dart';
import 'package:lynx/blocs/register/register_bloc.dart';

class RegisterOccupation extends StatefulWidget {
  const RegisterOccupation({super.key});
  static const String routeName = '/registerOccupation';

  @override
  State<RegisterOccupation> createState() => _RegisterOccupationState();
}

class _RegisterOccupationState extends State<RegisterOccupation> {
  final TextEditingController occupationController = TextEditingController();

  void updateOccupation(BuildContext context, String value) {
    context.read<RegisterBloc>().add(ContinueRegistration(
        user: (BlocProvider.of<RegisterBloc>(context).state as RegisterLoaded)
            .user
            .copyWith(occupation: value)));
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
              "Occupation",
              style: TextStyle(
                fontSize: textSize / 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2 * margin),

            // TODO: Make scroll_input.dart widget
            TextInput(
              inputLabel: "Enter your occupation",
              onChanged: (value) => updateOccupation(context, value),
            ),
            // RestrictedInput(length: 8, textEditController: occupationController,),
            SizedBox(
              height: screenHeight / 10,
              width: screenWidth / 1.2,
              child: Text(
                "Your occupation will appear on Lynx.",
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
