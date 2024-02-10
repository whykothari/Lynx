// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:lynx/blocs/group/group_bloc.dart';
// import 'package:lynx/blocs/profile/profile_bloc.dart';
// import 'package:lynx/widgets/widgets.dart';

// class GroupMembers extends StatefulWidget {
//   const GroupMembers({super.key});

//   static const String routeName = '/groupname';

//   static Route route() {
//     return MaterialPageRoute(
//         settings: const RouteSettings(name: routeName),
//         builder: (context) {
//           return const GroupMembers();
//         });
//   }

//   @override
//   State<GroupMembers> createState() => _GroupMembersState();
// }

// class _GroupMembersState extends State<GroupMembers> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color(0xFFD7CCB5),
//         title: const Text(
//           'GROUP MEMBERS',
//         ),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             const SizedBox(
//               height: 30,
//             ),
//             TextInput(
//               inputLabel: "Search for friends",
//               onChanged: (value) {
//                 // Passing ScaffoldMessengerState here. Could avoid by first
//                 // Checking database directly before firing addUserByPhone event
//                 if (value.length >= 10) {
//                   context.read<GroupBloc>().add(AddUserByPhone(
//                       inviter:
//                           (context.read<ProfileBloc>().state as ProfileLoaded)
//                               .user,
//                       group: (context.read<GroupBloc>().state as GroupLoaded)
//                           .group,
//                       phoneNumber: value,
//                       scaffoldMessenger: ScaffoldMessenger.of(context)));
//                 }
//               },
//               suffixIcon: const Icon(Icons.person_search_outlined),
//             ),
//             Button(
//                 buttonLabel: "Done",
//                 selectHandler: () {
//                   Navigator.of(context).pop();
//                 }),
//           ],
//         ),
//       ),
//     );
//   }
// }
