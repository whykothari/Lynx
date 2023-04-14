import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/models/models.dart' as models;

import 'package:lynx/screens/screens.dart';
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Container(
          child: const Text(
            'Neighborhood',
            style: TextStyle(
              color: Colors.black,
            ),
          ),
        ),
        backgroundColor: const Color(0x00000000),
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
            Text("Type or select the neighborhood your group is located."),
            TextInput(inputLabel: "Neighborhood Name"),
            // ListView(
            //   children: const [
            //     // TODO: Make this a function that returns a list
            //     // instead of hardcoding each one.
            //     Text("Harlem"),
            //     Text("Soho"),
            //   ],
            // ),
          ],
      ),
    );
  }
}
