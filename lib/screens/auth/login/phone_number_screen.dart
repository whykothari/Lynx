import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PhoneNumberScreen extends StatelessWidget {
  PhoneNumberScreen({super.key});

  final TextEditingController numberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final margin = 2.h;
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            SizedBox(height: 5 * margin),
            Text(
              "Phone Number",
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2 * margin),
            TextInput(
              inputLabel: "Enter your phone number",
              textEditController: numberController,
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 1 * margin),
            Text(
              "We will send you a text with a verification code. Message and data rates may apply.",
              style: TextStyle(
                fontSize: 15.sp,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 1 * margin),
            Button(
              () => context.read<AuthCubit>().sendCode(numberController.text),
              "SEND CODE",
            ),
          ],
        ),
      ),
    );
  }
}
