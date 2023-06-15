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
        print(BlocProvider.of<AuthCubit>(context).state);

        return BlocProvider.of<AuthCubit>(context).state is AuthLoggedOutState
            ? const SplashScreen()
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
  int _selectedIndex = 0;

  static const List<Widget> tabs = <Widget>[
    HomeScreen(),
    NotificationsScreen(),
    // ChatsScreen(),
    GroupsScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<GroupBloc>(
            create: (context) => GroupBloc(
                  databaseRepository: context.read<DatabaseRepository>(),
                )),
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
                  )),
        BlocProvider<SwipeBloc>(
          create: (context) => SwipeBloc(
            groupBloc: BlocProvider.of<GroupBloc>(context),
            databaseRepository: context.read<DatabaseRepository>(),
          )..add(LoadGroups()),
        )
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
            // BottomNavigationBarItem(
            //  icon: Icon(Icons.chat),
            //  label: 'Chats',
            //),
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
  
