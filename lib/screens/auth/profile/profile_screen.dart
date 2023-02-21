import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lynx/blocs/auth/auth_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/repositories/auth/auth_repository.dart';
import 'package:lynx/screens/auth/register/get_started_screen.dart';
import 'package:lynx/screens/auth/register/register_screen.dart';
import 'package:lynx/screens/auth/signin_screen/signin_screen.dart';
import 'package:lynx/screens/screens.dart';
import 'dart:io';

import 'package:lynx/widgets/text_input.dart';
import 'package:lynx/widgets/button.dart';

class CreateProfile extends StatefulWidget {
  const CreateProfile({super.key});
  static const String routeName = '/createProfile';

  static Route route() {
    return MaterialPageRoute(
        settings: RouteSettings(name: routeName),
        builder: (context) {
          print(BlocProvider.of<AuthCubit>(context).state);

          return BlocProvider.of<AuthCubit>(context).state is AuthLoggedOutState
              ? RegisterScreen()
              : HomeScreen();
        });
  }

  @override
  State<CreateProfile> createState() => _CreateProfileState();
}

class _CreateProfileState extends State<CreateProfile> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController occupationController = TextEditingController();
  final TextEditingController preferencesController = TextEditingController();
  XFile? image;
  final ImagePicker picker = ImagePicker();

  Future getImage(ImageSource media) async {
    var selectImage = await picker.pickImage(source: media);

    setState(() {
      // image = XFile(selectImage!.path);
      image = selectImage;
    });
  }

  void chooseImage() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          title: const Text("Select image from"),
          content: Container(
            child: Column(
              children: [
                Button(
                  () => {
                    Navigator.pop(context),
                    getImage(ImageSource.camera),
                  },
                  "Camera",
                ),
                Button(
                  () => {
                    Navigator.pop(context),
                    getImage(ImageSource.gallery),
                  },
                  "Gallery",
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _signOut() async {
    try {
      // Sign out the user
      RepositoryProvider.of<AuthRepository>(context).signOut();

      // Navigate to the signin screen
      Navigator.pushNamedAndRemoveUntil(
          context, RegisterScreen.routeName, (route) => false);
    } on FirebaseAuthException catch (e) {
      print("Sign out error: ${e.message}");
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get.lazyPut(() => ImageController());
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        // title: const Text("LYNX"),
        title: Container(
          child: Image.asset('assets/images/logo.png'),
          width: 50,
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.logout, color: Colors.black),
            onPressed: _signOut,
            // FirebaseAuth.instance.signOut(),
            // RepositoryProvider.of<AuthRepository>(context).signOut(),
          )
        ],
        backgroundColor: Color(0x00000000),
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(10),
          child: Column(
            children: [
              SizedBox(height: 50),
              IconButton(
                icon: Image.asset('assets/images/placeholder.png'),
                iconSize: 250,
                onPressed: chooseImage,
              ),
              const Text("Choose a profile photo"),
              // Button(chooseImage, "Upload photo"),
              TextInput(
                  inputLabel: "Enter your age",
                  textEditController: nameController),
              TextInput(
                  inputLabel: "Enter your hometown",
                  textEditController: ageController),
              TextInput(
                  inputLabel: "Enter your occupation",
                  textEditController: occupationController),
              TextInput(
                  inputLabel: "Enter your preferences",
                  textEditController: preferencesController),
              image != null
                  ? Image.file(File(image!.path))
                  : const Text("No image selected"),
              Button(
                  // TODO: API call to register the user profile
                  // TODO: Then navigate to the user's home screen
                  () => {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignIn(),
                          ),
                        ),
                      },
                  "Get Started"),
              // Expanded(
              //   child: Align(
              //     alignment: Alignment.bottomCenter,
              //     child: OutlinedButton(
              //       onPressed: () {
              //         // TODO: API call to register the user profile
              //         // TODO: Then navigate to the user's home screen
              //       },
              //       child: const Text("Get Started"),
              //     ),
              //   ),
              // ),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
