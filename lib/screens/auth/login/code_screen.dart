import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CodeScreen extends StatefulWidget {
  const CodeScreen({super.key});

  static const String routeName = '/code';

  @override
  State<CodeScreen> createState() => _CodeScreenState();
}

class _CodeScreenState extends State<CodeScreen> {
  late TextEditingController codeConfirmController;

  @override
  void initState() {
    super.initState();
    codeConfirmController = TextEditingController();
  }

  @override
  void dispose() {
    // codeConfirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textSize = 15.sp;
    final margin = 2.h;
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            SizedBox(height: 5 * margin),
            Text(
              "6 Digit Code",
              style: TextStyle(
                fontSize: textSize / 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2 * margin),
            RestrictedInput(
              length: 6,
              textEditController: codeConfirmController,
            ),
            SizedBox(height: 5 * margin),
            Button(
              () async {
                await context
                    .read<AuthCubit>()
                    .verifyCode(codeConfirmController.text)
                    .then((value) {
                  codeConfirmController.clear();
                  if (context.read<AuthCubit>().state is AuthLoggedInState) {
                    print("Code Confirm");
                    context.read<ProfileBloc>().add(LoadProfile(
                        userId: context.read<AuthBloc>().state.authUser!.uid));
                    context.read<GroupBloc>().add(LoadGroup(
                        groupId: context.read<AuthBloc>().state.user?.groupId));
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      BottomNav.routeName,
                      (Route<dynamic> route) => false,
                    );
                  } else {
                    const SnackBar(
                      content: Text('Error while logging in try again later.'),
                    );
                  }
                });
              },
              "CONTINUE",
            ),
          ],
        ),
      ),
    );
  }
}
