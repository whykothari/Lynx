import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

class CodeScreen extends StatelessWidget {
  CodeScreen({super.key});

  static const String routeName = '/code';

  final TextEditingController codeConfirmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            SizedBox(height: margin),
            SizedBox(height: margin),
            SizedBox(height: margin),
            SizedBox(height: margin),
            SizedBox(height: margin),
            Text(
              "6 Digit Code",
              style: TextStyle(
                fontSize: textSize / 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: margin),
            SizedBox(height: margin),
            RestrictedInput(
              length: 6,
              textEditController: codeConfirmController,
            ),
            SizedBox(height: margin),
            SizedBox(height: margin),
            SizedBox(height: margin),
            SizedBox(height: margin),
            SizedBox(height: margin),
            Button(
              () {
                BlocProvider.of<AuthCubit>(context)
                    .verifyCode(codeConfirmController.text);

                Navigator.of(context).pushNamedAndRemoveUntil(
                  BottomNav.routeName,
                  (Route<dynamic> route) => false,
                );
              },
              "CONTINUE",
            ),
          ],
        ),
      ),
    );
  }
}
