import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/blocs/group/group_bloc.dart' as GroupsBloc;
import 'package:lynx/blocs/profile/profile_bloc.dart';
import 'package:lynx/cubits/auth/auth_state.dart';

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

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const CreateGroup(),
      );
  /*
    return MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) {
          context.read<GroupsBloc.GroupBloc>().add(GroupsBloc.StartCreateGroup(
                  group: models.Group.empty.copyWith(memberIds: [
                (BlocProvider.of<AuthCubit>(context).state as AuthLoggedInState)
                    .user
                    .uid
              ])));

          return const CreateGroup();
        });
*/
  /*
        (context) {
          print(BlocProvider.of<AuthCubit>(context).state);

          return BlocProvider<RegisterBloc>(
            create: (context) => RegisterBloc(
              databaseRepository: context.read<DatabaseRepository>(),
              storageRepository: context.read<StorageRepository>(),
            ),
            child: const CreateGroup(),
          );
        }); 
  }*/


  @override
  State<CreateGroup> createState() => _CreateGroupState();
}

class _CreateGroupState extends State<CreateGroup> {
  @override
  Widget build(BuildContext context) {
    // Get.lazyPut(() => ImageController());

    // Only create/load group if we have not done so yet
    /*if (context.read<GroupsBloc.GroupBloc>().state
        is GroupsBloc.CreateGroupLoading) {
      context.read<GroupsBloc.GroupBloc>().add(GroupsBloc.LoadGroup(
          userId:
              (BlocProvider.of<AuthCubit>(context).state as AuthLoggedInState)
                  .user
                  .uid));
    }*/
    // TODO: Add check / wait until it has been determined that no group
    // exists
    context.read<GroupsBloc.GroupBloc>().add(GroupsBloc.StartCreateGroup(
            group: models.Group.empty.copyWith(memberIds: [
          (BlocProvider.of<AuthCubit>(context).state as AuthLoggedInState)
              .user
              .uid
        ])));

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
            TextInput(
              inputLabel: "Search for friends",
              onChanged: (value) {
                if (value.length >= 10) {
                  context.read<GroupsBloc.GroupBloc>().add(
                      GroupsBloc.AddUserByPhone(
                          group: (BlocProvider.of<GroupsBloc.GroupBloc>(context)
                                  .state as GroupsBloc.CreateGroupLoaded)
                              .group,
                          phoneNumber: value));
                }
                /*
                // Add to bloc instead of going directly to databse repository?
                // New event: Adding user by phone #
                await context
                    .read<DatabaseRepository>()
                    .getUserIdByPhoneNumber(value)
                    .then((value) {
                  if (value != null) {
                    context.read<GroupsBloc.GroupBloc>().add(
                        GroupsBloc.ContinueCreateGroup(
                            group:
                                (BlocProvider.of<GroupsBloc.GroupBloc>(context)
                                        .state as GroupsBloc.CreateGroupLoaded)
                                    .group
                                    .copyWith(
                                        memberIds:
                                            FieldValue.arrayUnion([value]))));
                  }
                });
                */
                /*var currMembers = List.empty(growable: true);
                currMembers.addAll(
                    (BlocProvider.of<GroupsBloc.GroupBloc>(context).state
                            as GroupsBloc.CreateGroupLoaded)
                        .group
                        .memberIds!);

                currMembers.add(value);
                context.read<GroupsBloc.GroupBloc>().add(
                    GroupsBloc.ContinueCreateGroup(
                        group: (BlocProvider.of<GroupsBloc.GroupBloc>(context)
                                .state as GroupsBloc.CreateGroupLoaded)
                            .group
                            .copyWith(memberIds: currMembers)));*/
              },
            ),
            Button(
                // TODO: backend.creategroup()

                () {
              print("CREATING GROUP!");
              context.read<GroupsBloc.GroupBloc>().add(GroupsBloc.CreateGroup(
                  group: (BlocProvider.of<GroupsBloc.GroupBloc>(context).state
                          as GroupsBloc.CreateGroupLoaded)
                      .group));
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
