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
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: const Color(0xFFA89686),
        title: const Text(
          'CREATE A GROUP',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // const SizedBox(height: 120),

            const Text("What are you looking to do?",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            
            _buildDivider(),
            Card(
              color: const Color(0XFFEEEEE),
              elevation: 0,
              margin: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 0,
              ),
              child: ListTile(
                trailing: const Icon(Icons.arrow_forward_ios_rounded),
                title: const Text("Activities"),
                onTap: () {
                  Navigator.of(context).pushNamed(
                    Activities.routeName,
                  );
                },
              ),
            ),
            _buildDivider(),
            Card(
              color: const Color(0XFFEEEEE),
              elevation: 0,
              margin: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 0,
              ),
              child: ListTile(
                trailing: const Icon(Icons.arrow_forward_ios_rounded),
                title: const Text("Neighborhood"),
                onTap: () {
                  Navigator.of(context).pushNamed(
                    Neighborhood.routeName,
                  );
                },
              ),
            ),
            _buildDivider(),
            Card(
              color: const Color(0XFFEEEEE),
              elevation: 0,
              margin: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 0,
              ),
              child: ListTile(
                trailing: const Icon(Icons.arrow_forward_ios_rounded),
                title: const Text("Group Name"),
                onTap: () {
                  Navigator.of(context).pushNamed(
                    GroupName.routeName,
                  );
                },
              ),
            ),
            _buildDivider(),
            Card(
              color: const Color(0XFFEEEEE),
              elevation: 0,
              margin: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 0,
              ),
              child: ListTile(
                trailing: const Icon(Icons.arrow_forward_ios_rounded),
                title: const Text("Gender Preferences"),
                onTap: () {
                  Navigator.of(context).pushNamed(
                    GenderPreferences.routeName,
                  );
                },
              ),
            ),
            _buildDivider(),
            const SizedBox(height: 30),
            const Text("Invite Friends",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            TextInput(
              inputLabel: "Search for friends",
              onChanged: (value) {
                // Passing ScaffoldMessengerState here. Could avoid by first
                // Checking database directly before firing addUserByPhone event
                if (value.length >= 10) {
                  context.read<group_bloc.GroupBloc>().add(
                      group_bloc.AddUserByPhone(
                          group: (BlocProvider.of<group_bloc.GroupBloc>(context)
                                  .state as group_bloc.CreateGroupLoaded)
                              .group,
                          phoneNumber: value,
                          scaffoldMessenger: ScaffoldMessenger.of(context)));
                }
              },
              suffixIcon: const Icon(Icons.person_search_outlined),
            ),
            const SizedBox(height: 30),
            Button(() {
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

  Container _buildDivider() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 8.0,
      ),
      width: double.infinity,
      height: 1.0,
      color: Colors.grey.shade300,
    );
  }
}
