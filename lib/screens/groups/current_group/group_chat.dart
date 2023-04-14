import 'package:flutter/material.dart';

class GroupChatScreen extends StatelessWidget {
  const GroupChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final margin = MediaQuery.of(context).size.height / 50;
    return Container(
      child: Column(
        children: [
          SizedBox(height: margin),
          SizedBox(height: margin),
          SizedBox(height: margin),
          SizedBox(height: margin),
          SizedBox(height: margin),
          SizedBox(height: margin),
          SizedBox(height: margin),
          SizedBox(height: margin),
          SizedBox(height: margin),
          // TODO: If no group
          Text("No friends have accepted your invite yet"),
        ],
      ),
    );
  }
}
