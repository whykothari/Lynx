import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/screens/register/register_gender.dart';
import 'package:image_picker/image_picker.dart';

import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:lynx/blocs/register/register_bloc.dart';

class RegisterProfilePicture extends StatefulWidget {
  const RegisterProfilePicture({super.key});
  static const String routeName = '/registerProfiePicture';

  static Route route() {
    return MaterialPageRoute(
        settings: RouteSettings(name: routeName),
        builder: (context) {
          return RegisterProfilePicture();
        });
  }
  @override
  State<RegisterProfilePicture> createState() => _RegisterProfilePictureState();
}

class _RegisterProfilePictureState extends State<RegisterProfilePicture> {

XFile? image;
  List<XFile?> additionalImages = [];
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
          content: Column(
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
        );
      },
    );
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
                "Profile Picture",
                style: TextStyle(
                  fontSize: textSize / 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: margin),
              SizedBox(height: margin),
              // TODO: Make scroll_input.dart widget
              IconButton(
              icon: Image.asset('assets/images/placeholder.png'),
              iconSize: 250,
              onPressed: chooseImage,
            ),
              // RestrictedInput(length: 8, textEditController: genderController,),
              SizedBox(
                height: screenHeight / 10,
                width: screenWidth / 1.2,
                child: Text(
                  "Your picture will be public.",
                  style: TextStyle(
                    fontSize: textSize / 60,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Button(
                  () => Navigator.of(context).pushNamed(
                        RegisterBirthday.routeName,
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
