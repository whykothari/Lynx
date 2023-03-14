import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

class CodeScreen extends StatefulWidget {
  const CodeScreen({super.key});

  static const String routeName = '/code';

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const CodeScreen(),
      );

  @override
  State<CodeScreen> createState() => _CodeScreenState();
}

class _CodeScreenState extends State<CodeScreen> {
  final TextEditingController codeConfirmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthLoggedOutState) {
          Navigator.of(context).pushReplacementNamed(LoginScreen.routeName);
        } else if (state is AuthCodeSentState) {
          Navigator.of(context).pushReplacementNamed(CodeScreen.routeName);
        } else if (state is AuthNewUserRegistrationState) {
          Navigator.of(context).pushReplacementNamed(RegisterName.routeName);
          // Navigator.of(context).pushReplacementNamed(RegisterBirthday.routeName);
        } else if (state is AuthLoggedInState) {
          Navigator.of(context).pushReplacementNamed(BottomNav.routeName);
        }
      },
      builder: (context, state) {
        return BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            return Scaffold(
              extendBodyBehindAppBar: true,
              appBar: AppBar(
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                centerTitle: true,
                title: SizedBox(
                  height: screenHeight / 15,
                  child: Image.asset(
                    'assets/images/logo_black.png',
                    fit: BoxFit.fitHeight,
                  ),
                ),
                backgroundColor: Color(0x00000000),
                elevation: 0,
              ),
              body: SafeArea(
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
                      // TextInput(
                      //   inputLabel: "Enter the 6 digit code we texted you",
                      //   textEditController: codeConfirmController,
                      // ),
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
                        () => BlocProvider.of<AuthCubit>(context)
                            .verifyCode(codeConfirmController.text),
                        // () => print(codeConfirmController.text),
                        "CONTINUE",
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
