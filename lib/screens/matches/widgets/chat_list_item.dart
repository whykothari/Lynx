import 'package:flutter/material.dart';

class ChatListItem extends StatelessWidget {
  final List<Map<String, dynamic>> members;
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
    required this.members,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Stack(
              children: members.length == 1
                  ? [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: const Color(0xFFA89686),
                        backgroundImage: NetworkImage((members[0]
                                    ['profilePicture'] as String)
                                .isEmpty
                            ? 'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA..'
                            : members[0]['profilePicture']),
                      ),
                    ]
                  : [
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color(0xFFA89686),
                          backgroundImage: NetworkImage((members[0]
                                      ['profilePicture'] as String)
                                  .isEmpty
                              ? 'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA..'
                              : members[0]['profilePicture']),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        child: CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color(0xFFA89686),
                          backgroundImage: NetworkImage((members[0]
                                      ['profilePicture'] as String)
                                  .isEmpty
                              ? 'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA..'
                              : members[0]['profilePicture']),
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
