import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/screens/screens.dart';

import 'package:lynx/blocs/blocs.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  static const String routeName = '/bottom_nav';

  static Route route() {
    return MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) {
        return BlocProvider.of<AuthBloc>(context).state.status ==
                AuthStatus.unauthenticated
            ? const SplashScreen()
            : BlocProvider.of<AuthCubit>(context).state
                    is AuthNewUserRegistrationState
                ? const Register()
                : const BottomNav();
      },
    );
  }

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  static List<Widget> tabs = <Widget>[
    ExploreScreen.exploreScreen(),
    HomeScreen.homeScreen(),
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
            userRepository: context.read<UserRepository>(),
          )..add(LoadProfile(
              userId: context.read<AuthBloc>().state.authUser!.uid)),
        ),
        BlocProvider<GroupBloc>(
          create: (context) => GroupBloc(
            authBloc: context.read<AuthBloc>(),
            userRepository: context.read<UserRepository>(),
            groupRepository: context.read<GroupRepository>(),
          )..add(LoadGroup(
              groupId: context.read<AuthBloc>().state.user != null
                  ? context.read<AuthBloc>().state.user!.groupId
                  : null)),
        ),
        BlocProvider<ExploreBloc>(
          create: (context) => ExploreBloc(
            authBloc: context.read<AuthBloc>(),
            exploreRepository: context.read<ExploreRepository>(),
          )..add(LoadExplores()),
        ),
      ],
      child: Scaffold(
        body: tabs.elementAt(_selectedIndex),
        bottomNavigationBar: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.location_city),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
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
