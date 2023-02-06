import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'package:lynx/widgets/text_input.dart';
import 'package:lynx/widgets/button.dart';

class CreateProfile extends StatefulWidget {
  const CreateProfile({super.key});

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

  @override
  Widget build(BuildContext context) {
    // Get.lazyPut(() => ImageController());
    return Scaffold(
      appBar: AppBar(
        // title: const Text("LYNX"),
        title: Image.asset('asset/images/placeholder.png'),
        backgroundColor: Color(0x00000000),
        elevation: 0,
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(10),
          child: Column(
            children: [
              const Text("Choose a profile photo"),
              Button(chooseImage, "Upload photo"),
              TextInput("Enter your age", nameController),
              TextInput("Enter your hometown", ageController),
              TextInput("Enter your occupation", occupationController),
              TextInput("Enter your preferences", preferencesController),
              image != null
                  ? Image.file(File(image!.path))
                  : const Text("No image selected"),
              Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: OutlinedButton(
                    onPressed: () {
                      // TODO: API call to register the user profile
                      // TODO: Then navigate to the user's home screen
                    },
                    child: const Text("Get Started"),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
