import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/register/register_bloc.dart';
import 'package:lynx/log.dart';

import 'package:lynx/widgets/text_input.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RegisterName extends StatefulWidget {
  const RegisterName({super.key});
  static const String routeName = '/registerName';

  @override
  State<RegisterName> createState() => _RegisterNameState();
}

class _RegisterNameState extends State<RegisterName> {
  void updateName(String value) {
    context.read<RegisterBloc>().add(ContinueRegistration(
        user: (context.read<RegisterBloc>().state as RegisterLoaded)
            .user
            .copyWith(name: value)));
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
            SizedBox(height: 15.h),
            Text(
              "First Name",
              style: TextStyle(
                color: const Color(0xFFD7CCB5),
                fontSize: 5.h,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 3.h),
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
