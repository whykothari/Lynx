import 'package:flutter/material.dart';

import '../../widgets/text_input.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  static const String routeName = '/chats';

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const ChatsScreen(),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        // title: const Text("LYNX"),
        title: Container(
          child: Image.asset('assets/images/logo_black.png'),
          width: 50,
        ),
        backgroundColor: const Color(0x00000000),
        elevation: 0,
        centerTitle: true,
      ),
      body: Scaffold()
    );
  }
}
