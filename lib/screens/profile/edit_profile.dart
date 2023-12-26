import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart' as lynx_models;
import 'package:lynx/repositories/storage/storage_repository.dart';
import 'package:lynx/widgets/widgets.dart' as lynx_widgets;
import 'package:responsive_sizer/responsive_sizer.dart';

class EditProfileWidget extends StatefulWidget {
  const EditProfileWidget({super.key});

  @override
  State<EditProfileWidget> createState() => _EditProfileWidgetState();
}

class _EditProfileWidgetState extends State<EditProfileWidget> {
  late lynx_models.User user;
  XFile? image;
  String? imageUrl;
  late ImagePicker picker;
  late TextEditingController nameController;
  late TextEditingController genderController;
  late TextEditingController birthdayController;
  late TextEditingController hometownController;
  late TextEditingController occupationController;

  @override
  void initState() {
    super.initState();
    user = (context.read<ProfileBloc>().state as ProfileLoaded).user;
    picker = ImagePicker();
    image = null;
    imageUrl = user.profilePicture;
    nameController = TextEditingController();
    genderController = TextEditingController();
    birthdayController = TextEditingController();
    hometownController = TextEditingController();
    occupationController = TextEditingController();
  }

  @override
  void dispose() {
    // Add dispose for controllers
    super.dispose();
  }

  void uploadProfilePicture(XFile? image) async {
    if (image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select an image."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    String? profilePictureUrl =
        await context.read<StorageRepository>().uploadImage(user, image);
    setState(() {
      user = user.copyWith(profilePicture: profilePictureUrl);
      imageUrl = profilePictureUrl;
    });
  }

  Future getImage(ImageSource media) async {
    try {
      XFile? selectImage =
          await picker.pickImage(source: media, maxWidth: 30.w);
      setState(() {
        image = selectImage;
      });
    } on PlatformException catch (exc) {
      print(exc.stacktrace);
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
    final state = context.read<ProfileBloc>().state;
    return state is ProfileLoaded
        ? SingleChildScrollView(
            child: Column(
              children: [
                IconButton(
                  icon: (imageUrl != null && imageUrl!.isNotEmpty)
                      ? Image.network(imageUrl!)
                      : image != null
                          ? Image.file(File(image!.path))
                          : Image.asset('assets/images/placeholder.png'),
                  iconSize: 100.w,
                  onPressed: chooseImage,
                ),
                Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      // SizedBox(height: 3.h),
                      lynx_widgets.TextInput(
                        inputLabel: "Name",
                        textEditController: nameController,
                        //onSubmitted: (value) => setState(
                        //    () => user = user.copyWith(name: value.toString())),
                      ),
                      // SizedBox(height: 3.h),
                      Row(
                        children: [
                          Expanded(
                            child: ListTile(
                              title: lynx_widgets.TextInput(
                                inputLabel: "Gender",
                                textEditController: genderController,
                                //onSubmitted: (value) => setState(() => user =
                                //    user.copyWith(gender: value.toString())),
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListTile(
                              title: lynx_widgets.TextInput(
                                inputLabel: "Birthday",
                                textEditController: birthdayController,
                                //onSubmitted: (value) => {}
                                //         setState(() => user =
                                // user.copyWith(birthday: value.toString())),
                              ),
                            ),
                          ),
                        ],
                      ),
                      // SizedBox(height: 3.h),
                      lynx_widgets.TextInput(
                        inputLabel: "Hometown",
                        textEditController: hometownController,
                        //onSubmitted: (value) => setState(() =>
                        //    user = user.copyWith(hometown: value.toString())),
                      ),
                      // SizedBox(height: 3.h),
                      lynx_widgets.TextInput(
                        inputLabel: "Occupation",
                        textEditController: occupationController,
                        //onSubmitted: (value) => setState(() =>
                        //    user = user.copyWith(occupation: value.toString())),
                      ),
                      // SizedBox(height: 3.h),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18)),
                            foregroundColor: Colors.white,
                            backgroundColor: const Color(0xFFA89686)),
                        onPressed: () => {
                          context.read<ProfileBloc>().add(UpdateUserProfile(
                              user: user.copyWith(
                                  name: nameController.text,
                                  gender: genderController.text,
                                  birthday: birthdayController.text,
                                  hometown: hometownController.text,
                                  occupation: occupationController.text)))
                        },
                        child: Text(
                          "Update",
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium!
                              .copyWith(color: Colors.white),
                          textAlign: TextAlign.left,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
        : const CircularProgressIndicator();
  }
}
