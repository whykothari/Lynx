import 'package:flutter/material.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/screens/groups/groups.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/widgets/widgets.dart';

class EditGroupScreen extends StatelessWidget {
  const EditGroupScreen({super.key});

  // static const String routeName = '/groups';

  // static Route route() => MaterialPageRoute(
  //       settings: const RouteSettings(name: routeName),
  //       builder: (context) => const GroupsScreen(),
  //     );

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;
    return Column(
      children: <Widget>[
        SizedBox(height: margin),
        SizedBox(height: margin),
        SizedBox(height: margin),
        SizedBox(height: margin),
        SizedBox(height: margin),
        Text(
          "What are you looking to do?",
          style: TextStyle(
            fontSize: textSize / 45,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: margin),
        SizedBox(height: margin),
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
            title: const Text("Tonight's Plan"),
            onTap: () {
              Navigator.of(context).pushNamed(
                PlanTonight.routeName,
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
            title: const Text("City"),
            onTap: () {
              Navigator.of(context).pushNamed(
                City.routeName,
              );
            },
          ),
        ),
        _buildDivider(),
        SizedBox(height: margin),
        SizedBox(height: margin),
        SizedBox(height: margin),
        const Text("Invite Friends",
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 30),
        TextInput(
          inputLabel: "Search for friends",
          onChanged: (value) {
            // Passing ScaffoldMessengerState here. Could avoid by first
            // Checking database directly before firing addUserByPhone event
            if (value.length >= 10) {
              context.read<GroupBloc>().add(AddUserByPhone(
                  inviter: (BlocProvider.of<ProfileBloc>(context).state
                          as ProfileLoaded)
                      .user,
                  group:
                      (BlocProvider.of<GroupBloc>(context).state as GroupLoaded)
                          .group,
                  phoneNumber: value,
                  scaffoldMessenger: ScaffoldMessenger.of(context)));
            }
          },
          suffixIcon: const Icon(Icons.person_search_outlined),
        ),
        const SizedBox(height: 30),
        Button(() {
          BlocProvider.of<GroupBloc>(context).add(DeleteGroup(
              group:
                  ((BlocProvider.of<GroupBloc>(context)).state as GroupLoaded)
                      .group));
        }, "Delete Group"),
      ],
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
