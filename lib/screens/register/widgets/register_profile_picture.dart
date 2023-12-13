import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RegisterProfilePicture extends StatefulWidget {
  const RegisterProfilePicture({super.key});
  static const String routeName = '/registerProfiePicture';

  @override
  State<RegisterProfilePicture> createState() => _RegisterProfilePictureState();
}

class _RegisterProfilePictureState extends State<RegisterProfilePicture> {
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
    final screenHeight = 100.h;
    final screenWidth = 100.w;
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            SizedBox(height: 1.5.h),
            Text(
              "Profile Picture",
              style: TextStyle(
                fontSize: 4.h,
                fontWeight: FontWeight.bold,
              ),
            ),
            // SizedBox(height: 3.h),
            // TODO: Make scroll_input.dart widget
            IconButton(
              icon: Image.asset('assets/images/placeholder.png'),
              iconSize: 250,
              onPressed: chooseImage,
            ),
            // RestrictedInput(length: 8, textEditController: genderController,),
            SizedBox(
              height: 4.h,
              width: 80.w,
              child: Text(
                "Your picture will be public.",
                style: TextStyle(
                  fontSize: 2.3.h,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
