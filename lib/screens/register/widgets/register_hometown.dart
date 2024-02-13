import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/log.dart';

import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RegisterHometown extends StatefulWidget {
  const RegisterHometown({super.key});
  static const String routeName = '/registerHometown';

  @override
  State<RegisterHometown> createState() => _RegisterHometownState();
}

class _RegisterHometownState extends State<RegisterHometown> {
  void updateHometown(BuildContext context, String value) {
    context.read<RegisterBloc>().add(ContinueRegistration(
        user: (context.read<RegisterBloc>().state as RegisterLoaded)
            .user
            .copyWith(hometown: value)));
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
              "Home",
              style: TextStyle(
                color: const Color(0xFFD7CCB5),
                fontSize: 5.h,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 3.h),
            TextInput(
              inputLabel: "Enter your Hometown",
              onChanged: (value) => updateHometown(context, value),
            ),
            SizedBox(
              height: screenHeight / 10,
              width: screenWidth / 1.2,
              child: Text(
                "Your hometown will be public.",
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
