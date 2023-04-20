import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/group/group_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/repositories/repositories.dart';

import 'package:lynx/screens/groups/current_group/edit_group.dart';
import 'package:lynx/screens/groups/current_group/group_chat.dart';

// TODO: refactor this cus ambiguous import otherwise
import 'package:lynx/screens/groups/create_group/create_group.dart'
    as CreateGroupScreen;

import '../../blocs/blocs.dart';

class GroupsScreen extends StatelessWidget {
  const GroupsScreen({super.key});

  static const String routeName = '/groups';

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const GroupsScreen(),
      );

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;

    // TODO: Loading icon or smth to avoid abrupt animation of group loading in
    // (screen switches)
    // TODO: Handling of user signing out, then signing in as diff user
    // Respective groups must be displayed. Currently handling this by
    // Emitting CreateGroupLoading from sign out action
    // Only create/load group if we have not done so yet
    if (context.read<GroupBloc>().state is CreateGroupLoading) {
      context.read<GroupBloc>().add(LoadGroup(
          userId:
              (BlocProvider.of<AuthCubit>(context).state as AuthLoggedInState)
                  .user
                  .uid));
    }

    return BlocBuilder<GroupBloc, GroupState>(builder: (context, state) {
      print(state);
      return state is HasActiveGroup
          ? DefaultTabController(
              length: 2,
              child: Scaffold(
                appBar: AppBar(
                  centerTitle: true,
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
                        databaseRepository: context.read<DatabaseRepository>(),
                      )..add(LoadChat(state.group.chatId)),
                      child: GroupChatScreen(),
                    ),
                    const EditGroupScreen(),
                  ],
                ),
              ),
            )
          : const CreateGroupScreen.CreateGroup();
    });
  }
}
