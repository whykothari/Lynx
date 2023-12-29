import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/repositories.dart';

import 'current_group/group_chat.dart';
import 'current_group/view_group.dart';

class GroupLoadedScreen extends StatefulWidget {
  final GroupLoaded groupLoadedState;
  const GroupLoadedScreen({super.key, required this.groupLoadedState});

  @override
  State<GroupLoadedScreen> createState() => _GroupLoadedScreenState();
}

class _GroupLoadedScreenState extends State<GroupLoadedScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: TabBar(
          labelPadding: EdgeInsets.zero, // this one make 0
          tabs: [
            Container(
              width: double.infinity,
              color: const Color(0xFFD7CCB5), // color same as background
              child: const Tab(
                text: 'Group Chat',
              ),
            ),
            Container(
              width: double.infinity,
              color: const Color(0xFFD7CCB5), // color same as background
              child: const Tab(
                text: 'View Group',
              ),
            ),
          ],
        ),
        body: TabBarView(
          children: <Widget>[
            BlocProvider<ChatBloc>(
              create: (context) => ChatBloc(
                chatRepository: context.read<ChatRepository>(),
              )..add(LoadChat(widget.groupLoadedState.group.chatId)),
              child: const GroupChatScreen(),
            ),
            ViewGroupScreen(groupLoadedState: widget.groupLoadedState),
          ],
        ),
      ),
    );
  }
}
