import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/log.dart';

import 'package:lynx/widgets/widgets.dart';
import 'package:lynx/blocs/register/register_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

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
        user: (context.read<RegisterBloc>().state as RegisterLoaded)
            .user
            .copyWith(occupation: value)));
    logger.i((context.read<RegisterBloc>().state as RegisterLoaded).user);
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = 100.h;
    final screenWidth = 100.w;
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            SizedBox(height: 8.h),
            Text(
              "Occupation",
              style: TextStyle(
                fontSize: 5.h,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 3.h),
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
                  fontSize: 2.h,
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
