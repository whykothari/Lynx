import 'package:flutter/material.dart';
import 'package:lynx/widgets/button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/group/group_bloc.dart';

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
    return Container(
      child: Column(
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
          SizedBox(height: margin),
          SizedBox(height: margin),
          SizedBox(height: margin),
          Divider(
            thickness: textSize / 300,
            indent: screenWidth / 10,
            endIndent: screenWidth / 10,
          ),
          Container(
            child: SizedBox(
              height: screenHeight / 20,
              width: screenWidth - screenWidth / 5,
              child: TextButton(
                onPressed: () {},
                child: Text('Activities'),
              ),
            ),
          ),
          Divider(
            thickness: textSize / 300,
            indent: screenWidth / 10,
            endIndent: screenWidth / 10,
          ),
          Container(
            child: SizedBox(
              height: screenHeight / 20,
              width: screenWidth - screenWidth / 5,
              child: TextButton(
                onPressed: () {},
                child: Text('Neighbourhood'),
              ),
            ),
          ),
          Divider(
            thickness: textSize / 300,
            indent: screenWidth / 10,
            endIndent: screenWidth / 10,
          ),
          Container(
            child: SizedBox(
              height: screenHeight / 20,
              width: screenWidth - screenWidth / 5,
              child: TextButton(
                onPressed: () {},
                child: Text('Group Name'),
              ),
            ),
          ),
          Divider(
            thickness: textSize / 300,
            indent: screenWidth / 10,
            endIndent: screenWidth / 10,
          ),
          Container(
            child: SizedBox(
              height: screenHeight / 20,
              width: screenWidth - screenWidth / 5,
              child: TextButton(
                onPressed: () {},
                child: Text('Gender Preference'),
              ),
            ),
          ),
          Divider(
            thickness: textSize / 300,
            indent: screenWidth / 10,
            endIndent: screenWidth / 10,
          ),
          SizedBox(height: margin),
          SizedBox(height: margin),
          SizedBox(height: margin),
          Text(
            "Add friends",
            style: TextStyle(
              fontSize: textSize / 45,
              fontWeight: FontWeight.bold,
            ),
          ),
          Button(() {
            BlocProvider.of<GroupBloc>(context).add(DeleteGroup(
                group: ((BlocProvider.of<GroupBloc>(context)).state
                        as HasActiveGroup)
                    .group));
          }, "Delete Group"),
        ],
      ),
    );
  }
}
