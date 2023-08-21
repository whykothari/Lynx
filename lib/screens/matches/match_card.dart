import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/models/models.dart' as lynx_models;
import 'package:lynx/blocs/blocs.dart';

import 'match_chats.dart';
import 'match_chats/chat_list_item.dart';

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
        userIconUrl: 'http://www.gravatar.com/avatar/?d=identicon',
        groupName: match.matchGroup.name,
        messagePreview: 'Hello everyone!',
        time: '9:30 PM',
      ),
    );
  }
}
