import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/screens/register/register_gender.dart';

import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';
//import 'package:lynx/cubits/register/signup_cubit.dart';
import 'package:lynx/blocs/register/register_bloc.dart';

class RegisterBirthday extends StatefulWidget {
  const RegisterBirthday({super.key});
  static const String routeName = '/registerBirthday';

  static Route route() {
    return MaterialPageRoute(
        settings: RouteSettings(name: routeName),
        builder: (context) {
          print(BlocProvider.of<AuthCubit>(context).state);
          print(BlocProvider.of<AuthCubit>(context).state.toString());

          return RegisterBirthday();
        });
  }

  @override
  State<RegisterBirthday> createState() => _RegisterBirthdayState();
}

class _RegisterBirthdayState extends State<RegisterBirthday> {
  final TextEditingController birthController = TextEditingController();

  void _signOut() async {
    try {
      // Sign out the user
      RepositoryProvider.of<AuthRepository>(context).signOut();

      // Navigate to the signin screen
      Navigator.pushNamedAndRemoveUntil(
          context, LoginScreen.routeName, (route) => false);
    } on FirebaseAuthException catch (e) {
      print("Sign out error: ${e.message}");
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;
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
                "Birthday",
                style: TextStyle(
                  fontSize: textSize / 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: margin),
              SizedBox(height: margin),
              // TODO: Make scroll_input.dart widget
              RestrictedInput(
                length: 8,
                //textEditController: birthController,
                /*onChanged: (value) {
                  context.read<SignupCubit>().birthdayChanged(value);
                },*/
                onChanged: (value) {
                  context.read<RegisterBloc>().add(UpdateUser(
                      user: (BlocProvider.of<RegisterBloc>(context).state
                              as RegisterLoaded)
                          .user
                          .copyWith(birthday: value)));
                },
              ),
              SizedBox(
                height: screenHeight / 10,
                width: screenWidth / 1.2,
                child: Text(
                  "Your age will be public.",
                  style: TextStyle(
                    fontSize: textSize / 60,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Button(
                  () => Navigator.of(context).pushNamed(
                        RegisterGender.routeName,
                      ),
                  "CONTINUE"),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
