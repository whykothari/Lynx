import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/log.dart';

import 'package:lynx/widgets/widgets.dart';
import 'package:lynx/blocs/register/register_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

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
        user: (context.read<RegisterBloc>().state as RegisterLoaded)
            .user
            .copyWith(school: value)));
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
              "School",
              style: TextStyle(
                color: const Color(0xFFD7CCB5),
                fontSize: 5.h,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 3.h),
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
                "Your school will appear on Lynx",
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
