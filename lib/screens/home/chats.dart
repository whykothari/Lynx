import 'package:flutter/material.dart';
import 'package:lynx/widgets/widgets.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  static const String routeName = '/chats';

  static Widget chatScreen() {
    return const ChatsScreen();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;
    return Scaffold(
      // extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        // automaticallyImplyLeading: false,
        title: SizedBox(
          height: screenHeight / 15,
          child: Image.asset(
            'assets/images/logo_black.png',
            fit: BoxFit.fitHeight,
          ),
        ),
        backgroundColor: const Color(0xFFA89686),
        // elevation: 0,
      ),
      body: SafeArea(
        child: Text("Chats"),
        // child: Center(
        //   child: Column(
        //     children: [
        //       SizedBox(height: margin),
        //       // TODO: Implement search function
        //       const TextInput(
        //         inputLabel: "Search",
        //         prefixIcon: Icon(Icons.search),
        //       ),
        //       ListView.builder(
        //         // itemCount: chatUsers.length,
        //         shrinkWrap: true,
        //         padding: const EdgeInsets.only(top: 16),
        //         // physics: const NeverScrollableScrollPhysics(),
        //         itemBuilder: (context, index) {
        //           return const ChatList(
        //             name: "Maggie",
        //             message: "Hello",
        //             time: "18:00",
        //           );
        //           // return ChatList(
        //           //   name: "Maggie",
        //           //   message: "Hello world",
        //           //   time: "18:00",
        //           //   isMessageRead: (index == 0 || index == 3) ? true : false,
        //           // );
        //         },
        //       ),
        //     ],
        //   ),
        // ),
      ),
    );
  }
}
