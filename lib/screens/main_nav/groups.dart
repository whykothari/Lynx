import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/repositories/repositories.dart';

import 'package:lynx/screens/groups/current_group/edit_group.dart';
import 'package:lynx/screens/groups/current_group/group_chat.dart';
import 'package:lynx/screens/groups/create_group/create_group.dart'
    as create_group_screen;

import '../../blocs/blocs.dart';

class GroupsScreen extends StatefulWidget {
  const GroupsScreen({super.key});

  static const String routeName = '/groups';

  static Widget groupScreen() {
    return const GroupsScreen();
  }

  @override
  State<GroupsScreen> createState() => _GroupsScreenState();
}

class _GroupsScreenState extends State<GroupsScreen> {
  // static Route route() => MaterialPageRoute(
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    // TODO: Loading icon or smth to avoid abrupt animation of group loading in
    // (screen switches)
    // TODO: Handling of user signing out, then signing in as diff user
    // Respective groups must be displayed. Currently handling this by
    // Emitting CreateGroupLoading from sign out action
    // Only create/load group if we have not done so yet
    // if (BlocProvider.of<GroupBloc>(context).state is CreateGroupLoading) {
    //   final profileState = BlocProvider.of<ProfileBloc>(context).state;
    //   if (profileState is ProfileLoaded) {
    //     context.read<GroupBloc>().add(LoadGroup(user: profileState.user));
    //   }
    // }

    return BlocBuilder<GroupBloc, GroupState>(builder: (context, state) {
      // print(state);
      return BlocProvider<RegisterGroupBloc>(
        create: (context) => RegisterGroupBloc(
          userRepository: context.read<UserRepository>(),
          groupRepository: context.read<GroupRepository>(),
        ),
        child: state is NoActiveGroup
            ? const create_group_screen.CreateGroup()
            : state is GroupLoaded
                ? DefaultTabController(
                    length: 2,
                    child: Scaffold(
                      appBar: AppBar(
                        centerTitle: true,
                        automaticallyImplyLeading: false,
                        title: SizedBox(
                          height: screenHeight / 15,
                          child: Image.asset(
                            'assets/images/logo_black.png',
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                        backgroundColor: const Color(0xFFA89686),
                        elevation: 0,
                        bottom: const TabBar(
                          tabs: [
                            Tab(
                              text: 'Group Chat',
                            ),
                            Tab(
                              text: 'Edit Group',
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
                            )..add(LoadChat(state.group.chatId)),
                            child: const GroupChatScreen(),
                          ),
                          const EditGroupScreen(),
                        ],
                      ),
                    ),
                  )
                : const CircularProgressIndicator(),
      );
    });
  }
}
