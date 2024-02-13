import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lynx/blocs/register/register_bloc.dart';
import 'package:lynx/log.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RegisterGender extends StatefulWidget {
  const RegisterGender({super.key});
  static const String routeName = '/registerGender';

  @override
  State<RegisterGender> createState() => _RegisterGenderState();
}

class _RegisterGenderState extends State<RegisterGender> {
  final TextEditingController genderController = TextEditingController();

  void updateGender(BuildContext context, String value) {
    context.read<RegisterBloc>().add(ContinueRegistration(
        user: (context.read<RegisterBloc>().state as RegisterLoaded)
            .user
            .copyWith(gender: value)));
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
              "Gender",
              style: TextStyle(
                color: const Color(0xFFD7CCB5),
                fontSize: 5.h,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 3.h),
            // TODO: Make scroll_input.dart widget
            TextInput(
              inputLabel: "Enter your gender",
              onChanged: (value) {
                updateGender(context, value);
              },
            ),
            // RestrictedInput(length: 8, textEditController: genderController,),
            SizedBox(
              height: screenHeight / 10,
              width: screenWidth / 1.2,
              child: Text(
                "Your gender will be public.",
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
