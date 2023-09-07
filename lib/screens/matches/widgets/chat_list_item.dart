import 'package:flutter/material.dart';

class ChatListItem extends StatelessWidget {
  final String userIconUrl;
  final String groupName;
  final String messagePreview;
  final String time;
  const ChatListItem({
    super.key,
    required this.userIconUrl,
    required this.groupName,
    required this.messagePreview,
    required this.time,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Stack(children: [
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: CircleAvatar(
                radius: 25,
                backgroundColor: const Color(0xFFA89686),
                backgroundImage: NetworkImage(userIconUrl),
              ),
            ),
            Positioned(
              bottom: 10,
              child: CircleAvatar(
                radius: 25,
                backgroundColor: const Color(0xFFA89686),
                backgroundImage: NetworkImage(userIconUrl),
              ),
            )
          ]),
          title: Text(groupName),
          subtitle: Text(messagePreview),
          trailing: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(time),
              const SizedBox(height: 4),
              const Icon(Icons.arrow_forward_ios),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(left: 0.06, right: 0.06),
          height: 1,
          color: const Color(0xFFA89686),
        ),
      ],
    );
  }
}
