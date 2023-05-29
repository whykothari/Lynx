import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/blocs/group/group_bloc.dart' as group_bloc;
import 'package:lynx/cubits/auth/auth_state.dart';

import 'package:lynx/models/models.dart' as models;

import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/widgets/widgets.dart';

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
    if (context.read<group_bloc.GroupBloc>().state
        is group_bloc.CreateGroupLoading) {
      final profileState = BlocProvider.of<ProfileBloc>(context).state;
      if (profileState is ProfileLoaded) {
        context.read<group_bloc.GroupBloc>().add(group_bloc.StartCreateGroup(
            group: models.Group.empty
                .copyWith(members: [profileState.user.userCard()])));
      } else {
        return const Center(child: CircularProgressIndicator());
      }
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        // title: const Text("LYNX"),
        title: Image.asset('assets/images/logo_black.png'),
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
                  context.read<group_bloc.GroupBloc>().add(
                      group_bloc.AddUserByPhone(
                          group: (BlocProvider.of<group_bloc.GroupBloc>(context)
                                  .state as group_bloc.CreateGroupLoaded)
                              .group,
                          phoneNumber: value));
                }
              },
            ),
            Button(
                // TODO: backend.creategroup()
                () {
              print("CREATING GROUP!");
              context.read<group_bloc.GroupBloc>().add(group_bloc.CreateGroup(
                  group: (BlocProvider.of<group_bloc.GroupBloc>(context).state
                          as group_bloc.CreateGroupLoaded)
                      .group));
            }, "Create"),
          ],
        ),
      ),
    );
  }
}
