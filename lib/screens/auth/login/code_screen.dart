import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CodeScreen extends StatefulWidget {
  final TextEditingController codeConfirmController;
  const CodeScreen({super.key, required this.codeConfirmController});

  static const String routeName = '/code';

  @override
  State<CodeScreen> createState() => _CodeScreenState();
}

class _CodeScreenState extends State<CodeScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      maintainBottomViewPadding: true,
      child: Center(
        child: Column(
          children: [
            SizedBox(height: 15.h),
            Text(
              "One Time Password",
              style: TextStyle(
                color: const Color(0xFFD7CCB5),
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              "Enter the 6 Digit Code sent to your phone number.",
              style: TextStyle(
                color: const Color(0xFFD7CCB5),
                fontSize: 15.sp,
                fontWeight: FontWeight.normal,
              ),
            ),
            SizedBox(height: 4.h),
            RestrictedInput(
              length: 6,
              textEditController: widget.codeConfirmController,
            ),
            SizedBox(height: 15.h),
            Button(
              buttonLabel: "CONTINUE",
              selectHandler: () async {
                await context
                    .read<AuthCubit>()
                    .verifyCode(widget.codeConfirmController.text);
                //     .then(
                //   (value) {
                //     if (context.read<AuthCubit>().state is AuthLoggedInState) {
                //       print("Code Confirm");
                //       context.read<ProfileBloc>().add(LoadProfile(
                //           userId:
                //               context.read<AuthBloc>().state.authUser!.uid));
                //       context.read<GroupBloc>().add(LoadGroup(
                //           groupId:
                //               context.read<AuthBloc>().state.user?.groupId));
                //       Navigator.of(context).pushNamedAndRemoveUntil(
                //         BottomNav.routeName,
                //         (Route<dynamic> route) => false,
                //       );
                //     } else {
                //       ScaffoldMessenger.of(context).showSnackBar(
                //         const SnackBar(
                //           content:
                //               Text('Error while logging in try again later.'),
                //         ),
                //       );
                //     }
                //   },
                // );
              },
            ),
          ],
        ),
      ),
    );
  }
}
