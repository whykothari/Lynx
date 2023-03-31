import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/models/models.dart' as models;

import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

import '../../../widgets/bottom_nav.dart';
import 'activities.dart';
import 'genderpreferences.dart';
import 'groupname.dart';
import 'neighborhood.dart';

class CreateGroup extends StatefulWidget {
  const CreateGroup({super.key});

  static const String routeName = '/createGroup';

  static Route route() {
    return MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) {
          print(BlocProvider.of<AuthCubit>(context).state);

          return BlocProvider<RegisterBloc>(
            create: (context) => RegisterBloc(
              databaseRepository: context.read<DatabaseRepository>(),
              storageRepository: context.read<StorageRepository>(),
            ),
            child: const CreateGroup(),
          );
        });
  }

  @override
  State<CreateGroup> createState() => _CreateGroupState();
}

class _CreateGroupState extends State<CreateGroup> {
  void foo() {}

  @override
  Widget build(BuildContext context) {
    // Get.lazyPut(() => ImageController());
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        // title: const Text("LYNX"),
        title: Container(
          child: Image.asset('assets/images/logo_black.png'),
        ),
        backgroundColor: const Color(0x00000000),
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("What are you looking to do?"),
            Button(() {
              Navigator.of(context).pushNamed(
                Activities.routeName,
              );
            }, "Activities"),
            Button(() {
              Navigator.of(context).pushNamed(
                Neighborhood.routeName,
              );
            }, "Neighborhood"),
            Button(() {
              Navigator.of(context).pushNamed(
                GroupName.routeName,
              );
            }, "Group Name"),
            Button(() {
              Navigator.of(context).pushNamed(
                GenderPreferences.routeName,
              );
            }, "Gender Preferences"),
            const TextInput(inputLabel: "Search for friends"),
            Button(() {
              // TODO: backend.creategroup()
            }, "Create"),
          ],
        ),
      ),
    );
  }
}
