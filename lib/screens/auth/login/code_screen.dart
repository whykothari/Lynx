import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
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
            SizedBox(height: 2 * margin),
            RestrictedInput(
              length: 6,
              textEditController: codeConfirmController,
            ),
            SizedBox(height: 5 * margin),
            Button(
              () {
                BlocProvider.of<AuthCubit>(context)
                    .verifyCode(codeConfirmController.text);
                context.read<ProfileBloc>().add(LoadProfile(
                    userId: context.read<AuthBloc>().state.authUser!.uid));
                context.read<GroupBloc>().add(LoadGroup(
                    groupId: context.read<AuthBloc>().state.user != null
                        ? context.read<AuthBloc>().state.user!.groupId
                        : null));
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
