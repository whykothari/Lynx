import 'package:flutter/material.dart';

class ChatListItem extends StatelessWidget {
  final List<Map<String, dynamic>> members;
  final String groupName;
  final String messagePreview;
  final String time;
  const ChatListItem({
    super.key,
    required this.groupName,
    required this.messagePreview,
    required this.time,
    required this.members,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFD7CCB5), // Color of the bottom border
            // width: 2.0, // Thickness of the border
          ),
        ),
        color: Colors.black,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        leading: Stack(
            children: members.length == 1
                ? [
                    CircleAvatar(
                      radius: 30,
                      // backgroundColor: Colors.black,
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
                        // backgroundColor: const Color(0xFFD7CCB5),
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
                        // backgroundColor: const Color(0xFFD7CCB5),
                        backgroundImage: NetworkImage((members[0]
                                    ['profilePicture'] as String)
                                .isEmpty
                            ? 'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA..'
                            : members[0]['profilePicture']),
                      ),
                    )
                  ]),
        title: Text(
          groupName,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w400,
          ),
        ),
        subtitle: Text(
          messagePreview,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
        trailing: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              time,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
