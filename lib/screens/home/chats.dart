import 'package:flutter/material.dart';
import 'package:lynx/widgets/widgets.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  static const String routeName = '/chats';

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const ChatsScreen(),
      );

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        title: SizedBox(
          height: screenHeight / 15,
          child: Image.asset(
            'assets/images/logo_black.png',
            fit: BoxFit.fitHeight,
          ),
        ),
        backgroundColor: Color(0xFFA89686),
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: margin),
              // TODO: Implement search function
              TextInput(
                inputLabel: "Search",
                prefixIcon: Icon(Icons.search),
              ),
              ListView.builder(
                // itemCount: chatUsers.length,
                shrinkWrap: true,
                padding: EdgeInsets.only(top: 16),
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return ChatList(
                    name: "Maggie",
                    message: "Hello",
                    time: "18:00",
                  );
                  // return ChatList(
                  //   name: "Maggie",
                  //   message: "Hello world",
                  //   time: "18:00",
                  //   isMessageRead: (index == 0 || index == 3) ? true : false,
                  // );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
