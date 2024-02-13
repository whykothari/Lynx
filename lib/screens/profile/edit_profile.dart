import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/blocs/group/group_bloc.dart';
import 'package:lynx/log.dart';
import 'package:lynx/models/models.dart' as lynx_models;
import 'package:lynx/widgets/widgets.dart' as lynx_widgets;
import 'package:lynx/widgets/widgets.dart';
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
  late TextEditingController ageController;
  late TextEditingController hometownController;
  late TextEditingController occupationController;

  @override
  void initState() {
    super.initState();
    user = (context.read<ProfileBloc>().state as ProfileLoaded).user;
    picker = ImagePicker();
    image = null;
    imageUrl = user.profilePicture;
    nameController = TextEditingController(text: user.name);
    genderController = TextEditingController(text: user.gender);
    ageController = TextEditingController(text: user.age.toString());
    hometownController = TextEditingController(text: user.hometown);
    occupationController = TextEditingController(text: user.occupation);
  }

  @override
  void dispose() {
    // Add dispose for controllers
    super.dispose();
  }

  void uploadUserProfilePicture(XFile? image) async {
    if (image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select an image."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    context.read<ProfileBloc>().add(UpdateUserProfilePicture(image: image));
    // String? profilePictureUrl =
    //     await context.read<StorageRepository>().uploadImage(user, image);
    // setState(() {
    //   user = user.copyWith(profilePicture: profilePictureUrl);
    //   imageUrl = profilePictureUrl;
    // });
  }

  Future getImage(ImageSource media) async {
    try {
      XFile? selectImage = await picker.pickImage(source: media);
      setState(() {
        uploadUserProfilePicture(selectImage);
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
    final state = context.read<ProfileBloc>().state;
    return state is ProfileLoaded
        ? Scaffold(
            backgroundColor: Colors.black,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 4.h),
                  IconButton(
                    icon: (imageUrl != null && imageUrl!.isNotEmpty)
                        ? Image.network(
                            imageUrl!,
                            fit: BoxFit.fill,
                            height: 30.h,
                          )
                        : image != null
                            ? Image.file(File(image!.path))
                            : Image.network(
                                'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179',
                                fit: BoxFit.fill,
                                height: 30.h,
                              ),
                    iconSize: 100.w,
                    onPressed: chooseImage,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(18.0),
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
                                  inputLabel: "Age",
                                  textEditController: ageController,
                                  //onSubmitted: (value) => {}
                                  //         setState(() => user =
                                  // user.copyWith(age: value.toString())),
                                  keyboardType: TextInputType.number,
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
                              backgroundColor: const Color(0xFFD7CCB5)),
                          onPressed: () {
                            context.read<ProfileBloc>().add(
                                  UpdateUserProfile(
                                    user: user.copyWith(
                                        name: nameController.text,
                                        gender: genderController.text,
                                        age: int.parse(ageController.text),
                                        hometown: hometownController.text,
                                        occupation: occupationController.text),
                                  ),
                                );
                            context.read<GroupBloc>().add(
                                  UpdateUserCard(
                                    user: user.copyWith(
                                        name: nameController.text,
                                        gender: genderController.text,
                                        age: int.parse(ageController.text),
                                        hometown: hometownController.text,
                                        occupation: occupationController.text),
                                  ),
                                );
                          },
                          child: Text(
                            "Update",
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium!
                                .copyWith(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold),
                            textAlign: TextAlign.left,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        : LoadingWidget.white;
  }
}
