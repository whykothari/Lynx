// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import 'package:lynx/blocs/register/register_bloc.dart';
// import 'package:lynx/widgets/widgets.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';

// class RegisterBirthday extends StatefulWidget {
//   const RegisterBirthday({super.key});
//   static const String routeName = '/registerBirthday';

//   @override
//   State<RegisterBirthday> createState() => _RegisterBirthdayState();
// }

// class _RegisterBirthdayState extends State<RegisterBirthday> {
//   final TextEditingController birthController = TextEditingController();

//   void updateBirthday(BuildContext context, String value) {
//     // context.read<RegisterBloc>().add(ContinueRegistration(
//     //     user: (context.read<RegisterBloc>().state as RegisterLoaded)
//     //         .user
//     //         .copyWith(birthday: value)));
//     // print((context.read<RegisterBloc>().state as RegisterLoaded).user);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = 100.h;
//     final screenWidth = 100.w;
//     return SafeArea(
//       child: Center(
//         child: Column(
//           children: [
//             SizedBox(height: 8.h),
//             Text(
//               "Birthday",
//               style: TextStyle(
//                 fontSize: 5.h,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             SizedBox(height: 3.h),
//             // TODO: Make scroll_input.dart widget
//             RestrictedInput(
//               length: 8,
//               onChanged: (value) => updateBirthday(context, value),
//             ),
//             SizedBox(
//               height: screenHeight / 10,
//               width: screenWidth / 1.2,
//               child: Text(
//                 "Your age will be public.",
//                 style: TextStyle(
//                   fontSize: 2.h,
//                   color: Colors.grey,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
