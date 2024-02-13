import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/log.dart';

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
  String? imageUrl;
  final ImagePicker picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    image = null;
    imageUrl = context.read<RegisterBloc>().state is RegisterLoaded
        ? (context.read<RegisterBloc>().state as RegisterLoaded)
            .user
            .profilePicture
        : null;
  }

  void uploadProfilePicture(XFile? image) {
    if (image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select an image."),
          // backgroundColor: Colors.red,
        ),
      );
      return;
    }
    context.read<RegisterBloc>().add(UpdateUserImages(
        user: (context.read<RegisterBloc>().state as RegisterLoaded).user,
        image: image));
    logger.i((context.read<RegisterBloc>().state as RegisterLoaded).user);
  }

  Future getImage(ImageSource media) async {
    try {
      XFile? selectImage =
          await picker.pickImage(source: media, maxWidth: 30.w);
      setState(() {
        image = selectImage;
      });
    } on PlatformException catch (exc) {
      loggerWS.e(exc.stacktrace);
    }
  }

  void chooseImage() {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return CupertinoActionSheet(
          title: Text("Select A Profile Picture",
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
          actions: <Widget>[
            CupertinoActionSheetAction(
              onPressed: () {
                getImage(ImageSource.camera);
                Navigator.pop(context);
              },
              child: const Text('Take Photo'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                getImage(ImageSource.gallery);
                Navigator.pop(context);
              },
              child: const Text('Choose Photo'),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          children: [
            SizedBox(height: 15.h),
            Text(
              "Profile Picture",
              style: TextStyle(
                color: const Color(0xFFD7CCB5),
                fontSize: 4.h,
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              icon: image != null
                  ? Image.file(File(image!.path))
                  : (imageUrl != null && imageUrl!.isNotEmpty)
                      ? Image.network(imageUrl!)
                      : const Icon(
                          Icons.image_search_rounded,
                          color: Colors.white70,
                        ),
              iconSize: 200,
              onPressed: chooseImage,
            ),
            SizedBox(
              height: 4.h,
              width: 80.w,
              child: const Text(
                "Your picture will be public.",
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFFD7CCB5),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            Button(
              buttonLabel: "Upload",
              selectHandler: () => uploadProfilePicture(image),
            ),
          ],
        ),
      ),
    );
  }
}
