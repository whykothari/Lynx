// import 'dart:io';

// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:image_picker/image_picker.dart';

// import 'package:lynx/blocs/blocs.dart';
// import 'package:lynx/cubits/auth/auth_cubit.dart';
// import 'package:lynx/models/models.dart' as models;
// import 'package:lynx/repositories/repositories.dart';
// import 'package:lynx/screens/screens.dart';
// import 'package:lynx/widgets/widgets.dart';

// class CreateProfile extends StatefulWidget {
//   const CreateProfile({super.key});
//   static const String routeName = '/createProfile';

//   static Route route() {
//     return MaterialPageRoute(
//         settings: const RouteSettings(name: routeName),
//         builder: (context) {
//           // print(BlocProvider.of<AuthCubit>(context).state);

//           return BlocProvider<RegisterBloc>(
//             create: (context) => RegisterBloc(
//               databaseRepository: context.read<DatabaseRepository>(),
//               storageRepository: context.read<StorageRepository>(),
//             ),
//             child: const CreateProfile(),
//           );
//         });
//   }

//   @override
//   State<CreateProfile> createState() => _CreateProfileState();
// }

// class _CreateProfileState extends State<CreateProfile> {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController ageController = TextEditingController();
//   final TextEditingController genderController = TextEditingController();
//   final TextEditingController locationController = TextEditingController();
//   final TextEditingController schoolController = TextEditingController();
//   final TextEditingController genderOrientationController =
//       TextEditingController();
//   final TextEditingController occupationController = TextEditingController();
//   // TODO: Add preferences later
//   final TextEditingController preferencesController = TextEditingController();
//   final TextEditingController interestsController = TextEditingController();

//   // TODO: Add image to user later
//   XFile? image;
//   List<XFile?> additionalImages = [];
//   final ImagePicker picker = ImagePicker();

//   Future getImage(ImageSource media) async {
//     var selectImage = await picker.pickImage(source: media);

//     setState(() {
//       // image = XFile(selectImage!.path);
//       image = selectImage;
//     });
//   }

//   void chooseImage() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(8),
//           ),
//           title: const Text("Select image from"),
//           content: Column(
//             children: [
//               Button(
//                 () => {
//                   Navigator.pop(context),
//                   getImage(ImageSource.camera),
//                 },
//                 "Camera",
//               ),
//               Button(
//                 () => {
//                   Navigator.pop(context),
//                   getImage(ImageSource.gallery),
//                 },
//                 "Gallery",
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   models.User _createUser() {
//     return models.User(
//       id: FirebaseAuth.instance.currentUser!.uid,
//       phoneNumber: FirebaseAuth.instance.currentUser!.phoneNumber!,
//       name: nameController.text,
//       age: int.parse(ageController.text == '' ? '0' : ageController.text),
//       gender: genderController.text,
//       // location: locationController.text,
//       hometown: locationController.text,
//       school: schoolController.text,
//       genderOrientation: genderOrientationController.text,
//       occupation: occupationController.text,
//       interests: interestsController.text.split(','),
//     );
//   }

//   void _signOut() async {
//     try {
//       BlocProvider.of<AuthCubit>(context).signOut().then(
//             (_) => Navigator.of(context).pushNamedAndRemoveUntil(
//                 SplashScreen.routeName, (route) => false),
//           );
//     } on FirebaseAuthException catch (e) {
//       print("Sign out error: ${e.message}");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Get.lazyPut(() => ImageController());
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         // title: const Text("LYNX"),
//         title: Image.asset('assets/images/logo_black.png'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout, color: Colors.black),
//             onPressed: _signOut,
//             // FirebaseAuth.instance.signOut(),
//             // RepositoryProvider.of<AuthRepository>(context).signOut(),
//           )
//         ],
//         backgroundColor: const Color(0x00000000),
//         elevation: 0,
//         centerTitle: true,
//       ),
//       body: Center(
//         child: ListView(
//           // margin: const EdgeInsets.all(10),
//           children: [
//             const SizedBox(height: 50),
//             IconButton(
//               icon: Image.asset('assets/images/placeholder.png'),
//               iconSize: 250,
//               onPressed: chooseImage,
//             ),
//             const Text("Choose a profile photo"),
//             // Button(chooseImage, "Upload photo"),
//             TextInput(
//                 inputLabel: "Enter your name",
//                 textEditController: nameController),
//             TextInput(
//                 inputLabel: "Enter your age",
//                 textEditController: ageController),
//             TextInput(
//               inputLabel: "Enter your gender",
//               textEditController: genderController,
//             ),
//             TextInput(
//               inputLabel: "Enter your location",
//               textEditController: locationController,
//             ),
//             TextInput(
//               inputLabel: "Enter where you studied",
//               textEditController: schoolController,
//             ),
//             TextInput(
//               inputLabel: "Enter your gender orientation",
//               textEditController: genderOrientationController,
//             ),
//             TextInput(
//               inputLabel: "Enter your occupation",
//               textEditController: occupationController,
//             ),
//             TextInput(
//               inputLabel: "Enter your preferences",
//               textEditController: preferencesController,
//             ),
//             TextInput(
//               inputLabel: "Enter your interests",
//               textEditController: interestsController,
//             ),
//             image != null
//                 ? Image.file(File(image!.path))
//                 : const Text("No image selected"),
//             Button(
//                 // TODO: API call to register the user profile
//                 // TODO: Then navigate to the user's home screen
//                 () async {
//               models.User user = _createUser();
//               await RepositoryProvider.of<DatabaseRepository>(context)
//                   .createUser(user)
//                   .then((value) {
//                 // BlocProvider.of<AuthCubit>(context).registerUser();
//                 Navigator.of(context).pushNamedAndRemoveUntil(
//                     BottomNav.routeName, (route) => false);
//               });
//             }, "Submit"),
//             Button(_signOut, "Sign Out"),
//             // Expanded(
//             //   child: Align(
//             //     alignment: Alignment.bottomCenter,
//             //     child: OutlinedButton(
//             //       onPressed: () {
//             //         // TODO: API call to register the user profile
//             //         // TODO: Then navigate to the user's home screen
//             //       },
//             //       child: const Text("Get Started"),
//             //     ),
//             //   ),
//             // ),
//             const SizedBox(height: 50),
//           ],
//         ),
//       ),
//     );
//   }
// }
