import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/repositories.dart';

import 'package:lynx/screens/groups/create_group.dart' as create_group_screen;
import 'package:lynx/screens/groups/group_loaded.dart';
import 'package:lynx/screens/screens.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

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
    final screenHeight = 100.h;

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

    return BlocBuilder<GroupBloc, GroupState>(
      builder: (context, state) {
        // print(state);
        return Scaffold(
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
            actions:
                (BlocProvider.of<GroupBloc>(context).state is NoActiveGroup)
                    ? <Widget>[
                        IconButton(
                          icon: const Icon(Icons.notifications),
                          iconSize: screenHeight / 22,
                          onPressed: () => Navigator.of(context).pushNamed(
                            NotificationsScreen.routeName,
                          ),
                        ),
                      ]
                    : null,
          ),
          // body: SafeArea(
          //   child: const TabBarView(
          body: BlocProvider<RegisterGroupBloc>(
            create: (context) => RegisterGroupBloc(
              userRepository: context.read<UserRepository>(),
              groupRepository: context.read<GroupRepository>(),
            ),
            child: state is NoActiveGroup
                ? const create_group_screen.CreateGroup()
                : state is GroupLoaded
                    ? GroupLoadedScreen(groupLoadedState: state)
                    : const CircularProgressIndicator(),
          ),
        );
      },
    );
  }
}
