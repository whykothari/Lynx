// import 'package:flutter/material.dart';
// import 'package:lynx/blocs/blocs.dart';
// import 'package:lynx/screens/groups/groups.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:lynx/widgets/widgets.dart';

// class EditGroupScreen extends StatelessWidget {
//   const EditGroupScreen({super.key});

//   // static const String routeName = '/groups';

//   // static Route route() => MaterialPageRoute(
//   //       settings: const RouteSettings(name: routeName),
//   //       builder: (context) => const GroupsScreen(),
//   //     );

//   @override
//   Widget build(BuildContext context) {
//     GroupLoaded groupLoadedState =
//         (BlocProvider.of<GroupBloc>(context).state as GroupLoaded);
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;
//     final textSize = MediaQuery.of(context).size.height;
//     final margin = MediaQuery.of(context).size.height / 50;
//     return SingleChildScrollView(
//         padding: EdgeInsetsDirectional.all(screenWidth / 20),
//         child: Column(
//           children: <Widget>[
//             SizedBox(height: margin),
//             SizedBox(height: margin),
//             CircleAvatar(
//               radius: 50,
//               backgroundColor: const Color(0xFFD7CCB5),
//               backgroundImage: NetworkImage(((BlocProvider.of<ProfileBloc>(
//                                   context)
//                               .state as ProfileLoaded)
//                           .user
//                           .profilePicture as String)
//                       .isEmpty
//                   ? 'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA..'
//                   : (BlocProvider.of<ProfileBloc>(context).state
//                           as ProfileLoaded)
//                       .user
//                       .profilePicture as String),
//             ),
//             // IconButton(
//             //     onPressed: () {},
//             //     icon: const Icon(
//             //       Icons.add_a_photo_outlined,
//             //       color: Color.fromARGB(255, 7, 5, 5),
//             //     )),
//             TextFormField(
//               style: const TextStyle(fontSize: 24),
//               textAlign: TextAlign.center,
//               decoration: const InputDecoration(
//                 // contentPadding: EdgeInsets.fromLTRB(20, 0, 20, 0),
//                 labelStyle: TextStyle(fontSize: 18),
//                 border: UnderlineInputBorder(),
//                 labelText: 'Group Name',
//               ),
//             ),
//             SizedBox(height: margin),
//             SizedBox(height: margin),
//             _buildDivider(),
//             Card(
//               color: const Color(0XFFEEEEE),
//               elevation: 0,
//               margin: const EdgeInsets.symmetric(
//                 vertical: 8.0,
//                 horizontal: 0,
//               ),
//               child: ListTile(
//                 trailing: const Icon(Icons.arrow_forward_ios_rounded),
//                 title: const Text("Tonight's Plan"),
//                 onTap: () {
//                   Navigator.of(context).pushNamed(
//                     PlanTonight.routeName,
//                   );
//                 },
//               ),
//             ),
//             _buildDivider(),
//             Card(
//               color: const Color(0XFFEEEEE),
//               elevation: 0,
//               margin: const EdgeInsets.symmetric(
//                 vertical: 8.0,
//                 horizontal: 0,
//               ),
//               child: ListTile(
//                 trailing: const Icon(Icons.arrow_forward_ios_rounded),
//                 title: const Text("City"),
//                 onTap: () {
//                   Navigator.of(context).pushNamed(
//                     City.routeName,
//                   );
//                 },
//               ),
//             ),
//             _buildDivider(),
//             Card(
//               color: const Color(0XFFEEEEE),
//               elevation: 0,
//               margin: const EdgeInsets.symmetric(
//                 vertical: 8.0,
//                 horizontal: 0,
//               ),
//               child: ListTile(
//                 trailing: const Icon(Icons.arrow_forward_ios_rounded),
//                 title: const Text("Group Members"),
//                 onTap: () {
//                   Navigator.of(context).pushNamed(
//                     GroupMembers.routeName,
//                   );
//                 },
//               ),
//             ),
//             _buildDivider(),
//             SizedBox(height: margin),
//             const SizedBox(height: 45),
//             Row(
//               children: [
//                 Button(() {
//                   BlocProvider.of<GroupBloc>(context).add(UpdateGroup(
//                       group: ((BlocProvider.of<GroupBloc>(context)).state
//                               as GroupLoaded)
//                           .group));
//                 }, "Save Group"),
//                 SizedBox(width: screenWidth / 10),
//                 Button(() {
//                   BlocProvider.of<GroupBloc>(context).add(DeleteGroup(
//                       group: ((BlocProvider.of<GroupBloc>(context)).state
//                               as GroupLoaded)
//                           .group));
//                 }, "Delete Group"),
//               ],
//             ),
//           ],
//         ));
//   }

//   Container _buildDivider() {
//     return Container(
//       margin: const EdgeInsets.symmetric(
//         horizontal: 8.0,
//       ),
//       width: double.infinity,
//       height: 1.0,
//       color: Colors.grey.shade300,
//     );
//   }
// }
