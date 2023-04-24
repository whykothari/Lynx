import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter/material.dart';

class ChatList extends StatefulWidget {
  const ChatList({this.name, this.message, this.time, super.key});
  final String? name;
  final String? message;
  final String? time;

  @override
  State<ChatList> createState() => _ChatListState();
}

class _ChatListState extends State<ChatList> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        child: Row(
          children: <Widget>[
            CircleAvatar(
              backgroundColor: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
