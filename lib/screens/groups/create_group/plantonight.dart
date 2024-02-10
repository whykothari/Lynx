// import 'package:flutter/material.dart';
// import 'package:lynx/widgets/widgets.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';

// class PlanTonight extends StatefulWidget {
//   const PlanTonight({super.key});

//   static const String routeName = '/tonights_plan';

//   static Route route() {
//     return MaterialPageRoute(
//         settings: const RouteSettings(name: routeName),
//         builder: (context) {
//           return const PlanTonight();
//         });
//   }

//   @override
//   State<PlanTonight> createState() => _PlanTonightState();
// }

// class _PlanTonightState extends State<PlanTonight> {
//   final TextEditingController _tagController = TextEditingController();
//   final int maxTags = 5;
//   List<String> tags = [];

//   void addTag(String tag) {
//     if (tag.isNotEmpty && tags.length < maxTags) {
//       setState(() {
//         tags.add(tag);
//       });
//       _tagController.clear();
//     }
//   }

//   void confirmDelete(String tag) {
//     int index = tags.indexOf(tag);
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text('Confirm Delete'),
//           content: const Text('Are you sure you want to delete this tag?'),
//           actions: <Widget>[
//             TextButton(
//               child: const Text('Cancel'),
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//             ),
//             TextButton(
//               child: const Text('Delete'),
//               onPressed: () {
//                 setState(() {
//                   tags.removeAt(index);
//                 });
//                 Navigator.of(context).pop();
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }

//   Widget _buildChip(String tag) {
//     return GestureDetector(
//       onTap: () => confirmDelete(tag),
//       child: Chip(
//         label: Text(tag),
//         backgroundColor: const Color(0xFFD7CCB5),
//         padding: const EdgeInsetsDirectional.all(15),
//         elevation: 1.0,
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = 100.h;
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Tonight's Plan",
//         ),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         centerTitle: true,
//         backgroundColor: const Color(0xFFD7CCB5),
//       ),
//       body: Center(
//         child: Expanded(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: <Widget>[
//               const SizedBox(
//                 height: 30,
//               ),
//               const Text(
//                 "Whats the plan tonight?",
//                 style: TextStyle(fontWeight: FontWeight.w300, fontSize: 13),
//               ),
//               const Text(
//                 "Type the names of the places you plan to go tonight!",
//                 style: TextStyle(fontWeight: FontWeight.w300, fontSize: 13),
//               ),
//               const SizedBox(height: 15),
//               SizedBox(
//                 height: screenHeight * 0.5, // Half the screen height
//                 child: Center(
//                   child: Wrap(
//                     spacing: 20.0, // Gap between adjacent chips
//                     runSpacing: 20.0, // Gap between lines
//                     alignment: WrapAlignment.start,
//                     children: tags.map((tag) => _buildChip(tag)).toList(),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 15),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                 child: TextField(
//                   controller: _tagController,
//                   onSubmitted: (value) {
//                     addTag(value);
//                   },
//                   decoration: InputDecoration(
//                     labelText: 'Enter new tag',
//                     suffixIcon: IconButton(
//                       icon: const Icon(Icons.add),
//                       onPressed: () {
//                         addTag(_tagController.text);
//                       },
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 30),
//               Button(() {
//                 // TODO: Add backend call to save tags
//               }, 'Save'),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
