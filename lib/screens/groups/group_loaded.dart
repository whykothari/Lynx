import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/repositories.dart';

import 'current_group/edit_group.dart';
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
    final screenHeight = MediaQuery.of(context).size.height;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          automaticallyImplyLeading: false,
          backgroundColor: const Color(0xFFA89686),
          elevation: 0,
          title: const TabBar(
            tabs: [
              Tab(
                text: 'Group Chat',
              ),
              Tab(
                text: 'View Group',
              ),
            ],
          ),
        ),
        // body: SafeArea(
        //   child: const TabBarView(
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
