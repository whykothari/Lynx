import 'package:flutter/material.dart';

import 'package:lynx/widgets/widgets.dart';

class Neighborhood extends StatefulWidget {
  const Neighborhood({super.key});

  static const String routeName = '/neighborhood';

  static Route route() {
    return MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) {
          return const Neighborhood();
        });
  }

  @override
  State<Neighborhood> createState() => _NeighborhoodState();
}

class _NeighborhoodState extends State<Neighborhood> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0x00000000),
        title: const Text(
          'Neighborhood',
          style: TextStyle(
            color: Colors.black,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        // elevation: 0,
        centerTitle: true,
      ),
      body: const Center(
        child: Column(
          children: [
            SizedBox(
              height: 30,
            ),
            Text("Type or select the neighborhood your group is located."),
            SizedBox(
              height: 30,
            ),
            TextInput(inputLabel: "Neighborhood Name"),
            // TODO: Make this a function that returns a list instead of hardcoding each one.
          ],
        ),
      ),
    );
  }
}
