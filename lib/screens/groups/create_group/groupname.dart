import 'package:flutter/material.dart';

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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFA89686),
        title: const Text(
          'GROUP NAME',
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 30,
            ),
            const Text(
              "Create a name for your group.",
              style: TextStyle(fontWeight: FontWeight.w300, fontSize: 13),
            ),
            const Text(
              "This is what other users will see so make sure to be clear!",
              style: TextStyle(fontWeight: FontWeight.w300, fontSize: 13),
            ),
            const SizedBox(
              height: 30,
            ),
            const TextInput(inputLabel: "Group Name"),
            const SizedBox(height: 30),
            Button(() {
              Navigator.of(context).pop();
            }, "Done"),
          ],
        ),
      ),
    );
  }
}
