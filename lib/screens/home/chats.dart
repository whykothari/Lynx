import 'package:flutter/material.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});
  static const String routeName = '/chats';

  static Route route() => MaterialPageRoute(
        settings: RouteSettings(name: routeName),
        builder: (context) => ChatsScreen(),
      );

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
