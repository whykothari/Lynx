import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PhoneNumberScreen extends StatefulWidget {
  final TextEditingController phoneNumberController;
  const PhoneNumberScreen({super.key, required this.phoneNumberController});

  @override
  State<PhoneNumberScreen> createState() => _PhoneNumberScreenState();
}

class _PhoneNumberScreenState extends State<PhoneNumberScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: Colors.black,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 15.h),
              Text(
                "Phone Number",
                style: TextStyle(
                  color: const Color(0xFFD7CCB5),
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 2.h),
              TextInput(
                inputLabel: "Enter your phone number",
                textEditController: widget.phoneNumberController,
                keyboardType: TextInputType.number,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                child: Text(
                  "We will send you a text with a verification code. Message and data rates may apply.",
                  style: TextStyle(
                    fontSize: 15.sp,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 15.h),
              Button(
                buttonLabel: "SEND CODE",
                selectHandler: () => context
                    .read<AuthCubit>()
                    .sendCode(widget.phoneNumberController.text),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
