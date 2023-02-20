import 'package:flutter/material.dart';

class GroupsScreen extends StatelessWidget {
  const GroupsScreen({super.key});
  static const String routeName = '/groups';

  static Route route() => MaterialPageRoute(
        settings: RouteSettings(name: routeName),
        builder: (context) => GroupsScreen(),
      );

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
