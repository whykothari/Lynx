import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/models/models.dart' as models;

import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

class Activities extends StatefulWidget {
  const Activities({super.key});

  static const String routeName = '/activities';

  static Route route() {
    return MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) {
          return const Activities();
        });
  }

  @override
  State<Activities> createState() => _ActivitiesState();
}

class _ActivitiesState extends State<Activities> {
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
            'Activities',
            style: TextStyle(
              color: Colors.black,
            ),
          ),
        ),
        backgroundColor: const Color(0x00000000),
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: ListView(
          children: [
            // TODO: Make this a function that returns a list of checkboxes
            // instead of hardcoding each one.
            CheckboxListTile(
              tileColor: Colors.white,
              title: const Text('Club'),
              value: true,
              onChanged: (bool? value) {},
            ),
            CheckboxListTile(
              title: const Text('Comedy Club'),
              value: true,
              onChanged: (bool? value) {},
            ),
            CheckboxListTile(
              title: const Text('Lowkey Bar'),
              value: true,
              onChanged: (bool? value) {},
            ),
            CheckboxListTile(
              title: const Text('Sports Bar'),
              value: true,
              onChanged: (bool? value) {},
            ),
            CheckboxListTile(
              title: const Text('Karaoke'),
              value: true,
              onChanged: (bool? value) {},
            ),
            CheckboxListTile(
              title: const Text('Lowkey Bar'),
              value: true,
              onChanged: (bool? value) {},
            ),
          ],
        ),
      ),
    );
  }
}
