import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lynx/models/models.dart' as lynx_models;
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;

import 'chat_list_item.dart';

class GroupMatchCard extends StatelessWidget {
  final lynx_models.Match match;
  final Function(bool) switchScreen;
  final Function(lynx_models.Match) selectMatchChat;

  const GroupMatchCard({
    super.key,
    required this.match,
    required this.switchScreen,
    required this.selectMatchChat,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // final profile = BlocProvider.of<ProfileBloc>(context).state;
        // if (profile is ProfileLoaded) {
        //   final lynx_models.User user = profile.user;
        //   Navigator.pushNamed(
        //     context,
        //     MatchesChatScreen.routeName,
        //     arguments: {'match': match, 'user': user},
        //   );
        // }
        switchScreen(false);
        selectMatchChat(match);
      },
      child: ChatListItem(
        groupName: match.matchGroup.name.isNotEmpty
            ? match.matchGroup.name
            : match.matchGroup.members.length == 1
                ? match.matchGroup.members[0]['name']
                : match.matchGroup.members[0]['name'] +
                    ' & ' +
                    match.matchGroup.members[1]['name'],
        messagePreview: match.chat.lastMessage != null
            ? (match.chat.lastMessage!.type == types.MessageType.text
                ? (match.chat.lastMessage as types.TextMessage).text
                : "Sent a ${match.chat.lastMessage!.type}")
            : 'Send a message now!',
        time: match.chat.timestamp != null
            ? DateFormat('HH:mm').format(DateTime.parse(match.chat.timestamp!))
            : '',
        members: match.matchGroup.members,
      ),
    );
  }
}
