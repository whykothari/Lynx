import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/log.dart';
import 'package:lynx/screens/screens.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  static const String routeName = '/bottom_nav';

  static Route route() {
    logger.i('BottomNav route');
    return MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) {
        // return BlocProvider.of<AuthBloc>(context).state.status ==
        //         AuthStatus.unauthenticated
        //     ? const SplashScreen()
        //     : BlocProvider.of<AuthCubit>(context).state
        //             is AuthNewUserRegistrationState
        //         ? const Register()
        //         : const BottomNav();
        return const BottomNav();
      },
    );
  }

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  late int _selectedIndex;
  final List<Widget Function()> tabs = [
    ExploreScreen.exploreScreen,
    HomeScreen.homeScreen,
    MatchesScreen.matchesScreen,
    GroupsScreen.groupScreen,
    ProfileScreen.profileScreen,
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    if (index == 4) {
      print("HERE");
      context.read<GroupBloc>().add(
          LoadGroup(groupId: context.read<AuthBloc>().state.user!.groupId));
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Container(child: tabs[_selectedIndex]()),
        bottomNavigationBar: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.location_city),
              label: 'Explore',
              activeIcon: Icon(Icons.location_city),
              backgroundColor: Colors.black,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
              backgroundColor: Colors.black,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat),
              label: 'Matches',
              backgroundColor: Colors.black,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.group),
              label: 'Group',
              backgroundColor: Colors.black,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
              backgroundColor: Colors.black,
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: const Color(0xFFD7CCB5),
          onTap: (index) => _onItemTapped(index, context),
          unselectedItemColor: Colors.grey,
        ),
      ),
    );
  }
}
