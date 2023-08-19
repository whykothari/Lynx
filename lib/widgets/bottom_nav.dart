import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/screens/screens.dart';

import '../blocs/blocs.dart';
import 'package:lynx/blocs/group/group_bloc.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  static const String routeName = '/bottom_nav';

  static Route route() {
    return MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) {
        // print(BlocProvider.of<AuthBloc>(context).state);
        return BlocProvider.of<AuthBloc>(context).state.status ==
                AuthStatus.unauthenticated
            ? SplashScreen()
            : BlocProvider.of<AuthCubit>(context).state
                    is AuthNewUserRegistrationState
                ? const RegisterName()
                : const BottomNav();
      },
    );
  }

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  static List<Widget> tabs = <Widget>[
    HomeScreen.homeScreen(),
    NotificationsScreen.notificationScreen(),
    MatchesScreen.matchesScreen(),
    GroupsScreen.groupScreen(),
    ProfileScreen.profileScreen(),
  ];
  int _selectedIndex = tabs.length - 1;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProfileBloc>(
          create: (context) => ProfileBloc(
            authBloc: context.read<AuthBloc>(),
            databaseRepository: context.read<DatabaseRepository>(),
          )..add(LoadProfile(
              userId: context.read<AuthBloc>().state.authUser!.uid)),
        ),
        BlocProvider<GroupBloc>(
          create: (context) => GroupBloc(
            authBloc: context.read<AuthBloc>(),
            databaseRepository: context.read<DatabaseRepository>(),
          )..add(
              LoadGroup(groupId: context.read<AuthBloc>().state.user!.groupId)),
        ),
      ],
      child: Scaffold(
        body: tabs.elementAt(_selectedIndex),
        bottomNavigationBar: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications),
              label: 'Ping',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat),
              label: 'Chats',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.group),
              label: 'Groups',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.amber[800],
          onTap: _onItemTapped,
          unselectedItemColor: Colors.grey,
        ),
      ),
    );
  }
}
    /*
    BlocProvider<ProfileBloc>(
      create: (context) => ProfileBloc(
        authCubit: BlocProvider.of<AuthCubit>(context),
        databaseRepository: context.read<DatabaseRepository>(),
      )..add(
          LoadProfile(
              userId: (BlocProvider.of<AuthCubit>(context).state
                      as AuthLoggedInState)
                  .user
                  .uid),
        ),
      child: Scaffold(
        body: tabs.elementAt(_selectedIndex),
        bottomNavigationBar: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications),
              label: 'Ping',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat),
              label: 'Chats',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.group),
              label: 'Groups',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.amber[800],
          onTap: _onItemTapped,
          unselectedItemColor: Colors.grey,
        ),
      ),
    );*/
  
