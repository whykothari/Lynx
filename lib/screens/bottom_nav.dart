import 'package:flutter/material.dart';
import 'package:lynx/screens/screens.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  static const String routeName = '/bottom_nav';

  static Route route() {
    print('BottomNav route');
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

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(child: tabs[_selectedIndex]()),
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
    );
  }
}
