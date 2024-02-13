import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/utils.dart';
import 'package:lynx/blocs/register/register_bloc.dart';
import 'package:lynx/log.dart';

import 'package:lynx/widgets/text_input.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RegisterAge extends StatefulWidget {
  const RegisterAge({super.key});
  static const String routeName = '/registerName';

  @override
  State<RegisterAge> createState() => _RegisterAgeState();
}

class _RegisterAgeState extends State<RegisterAge> {
  void updateAge(String value) {
    context.read<RegisterBloc>().add(ContinueRegistration(
        user: (context.read<RegisterBloc>().state as RegisterLoaded)
            .user
            .copyWith(age: int.parse(value))));
    logger.i((context.read<RegisterBloc>().state as RegisterLoaded).user.age);
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = 100.h;
    final screenWidth = 100.w;
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            SizedBox(height: 15.h),
            Text(
              "Age",
              style: TextStyle(
                color: const Color(0xFFD7CCB5),
                fontSize: 5.h,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 3.h),
            TextInput(
              inputLabel: "How old are you?",
              onChanged: (value) => updateAge(value),
            ),
            SizedBox(
              height: screenHeight / 10,
              width: screenWidth / 1.2,
              child: Text(
                "This is how old people will think you are on Lynx.",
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
