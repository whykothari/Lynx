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
    return SingleChildScrollView(
      child:
    Column(
      children: <Widget>[
        SizedBox(height: margin),
        SizedBox(height: margin),
        CircleAvatar(
          radius: 50,
          backgroundImage: AssetImage("assets/images/placeholder.png"),
        ),
        IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.add_a_photo_outlined,
              color: Colors.black,
            )),
        TextFormField(
          style: TextStyle(fontSize: 24),
          decoration: const InputDecoration(
            contentPadding: EdgeInsets.fromLTRB(20, 0, 20, 0),
            labelStyle: TextStyle(fontSize: 18),
            border: UnderlineInputBorder(),
            labelText: 'Group Name',
          ),
        ),
        SizedBox(height: margin),
        SizedBox(height: margin),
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
        Card(
          color: const Color(0XFFEEEEE),
          elevation: 0,
          margin: const EdgeInsets.symmetric(
            vertical: 8.0,
            horizontal: 0,
          ),
          child: ListTile(
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
            title: const Text("Group Members"),
            onTap: () {
              Navigator.of(context).pushNamed(
                GroupMembers.routeName,
              );
            },
          ),
        ),
        _buildDivider(),
        SizedBox(height: margin),
        const SizedBox(height: 30),
        Button(() {
          BlocProvider.of<GroupBloc>(context).add(DeleteGroup(
              group:
                  ((BlocProvider.of<GroupBloc>(context)).state as GroupLoaded)
                      .group));
        }, "Delete Group"),
      ],
    ));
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
