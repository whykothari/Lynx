// import 'package:flutter/material.dart';

// import 'package:lynx/widgets/widgets.dart';

// class City extends StatefulWidget {
//   const City({super.key});

//   static const String routeName = '/city';

//   static Route route() {
//     return MaterialPageRoute(
//         settings: const RouteSettings(name: routeName),
//         builder: (context) {
//           return const City();
//         });
//   }

//   @override
//   State<City> createState() => _CityState();
// }

// class _CityState extends State<City> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color(0xFFD7CCB5),
//         title: const Text(
//           'Neighborhood',
//           style: TextStyle(
//             color: Colors.black,
//           ),
//         ),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         // elevation: 0,
//         centerTitle: true,
//       ),
//       body: const Center(
//         child: Column(
//           children: [
//             SizedBox(
//               height: 30,
//             ),
//             Text("Type or select the city your group is located."),
//             SizedBox(
//               height: 30,
//             ),
//             TextInput(inputLabel: "City Name"),
//             // TODO: Make this a function that returns a list instead of hardcoding each one.
//           ],
//         ),
//       ),
//     );
//   }
// }
