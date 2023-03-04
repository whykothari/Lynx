import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'package:lynx/widgets/text_input.dart';
import 'package:lynx/widgets/button.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

class RegisterBirthday extends StatefulWidget {
  const RegisterBirthday({super.key});
  static const String routeName = '/registerBirthday';

  static Route route() {
    return MaterialPageRoute(
        settings: RouteSettings(name: routeName),
        builder: (context) {
          print(BlocProvider.of<AuthCubit>(context).state);

          return RegisterBirthday();
        });
  }

  @override
  State<RegisterBirthday> createState() => _RegisterBirthdayState();
}

class _RegisterBirthdayState extends State<RegisterBirthday> {
  final TextEditingController nameController = TextEditingController();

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
              TextInput(
                inputLabel: "Enter your birthday",
                textEditController: nameController,
              ),
              // RestrictedInput(length: 8, textEditController: nameController,),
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
                  () => BlocProvider.of<AuthCubit>(context).signOut().then(
                        (ctx) => Navigator.of(context).pushNamedAndRemoveUntil(
                          GetStartedScreen.routeName,
                          (route) => false,
                        ),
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
