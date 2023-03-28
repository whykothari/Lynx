import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/models/models.dart' as models;

import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

class GroupName extends StatefulWidget {
  const GroupName({super.key});

  static const String routeName = '/groupname';

  static Route route() {
    return MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) {
          return const GroupName();
        });
  }

  @override
  State<GroupName> createState() => _GroupNameState();
}

class _GroupNameState extends State<GroupName> {
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
