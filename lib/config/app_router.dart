import 'package:flutter/material.dart';

import '../widgets/bottom_nav.dart';
import '/screens/screens.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    print('The Route is: ${settings.name}');
    switch (settings.name) {
      case '/':
        return GetStartedScreen.route();
      case GetStartedScreen.routeName:
        return GetStartedScreen.route();
      case LoginScreen.routeName:
        return LoginScreen.route();
      case CodeScreen.routeName:
        return CodeScreen.route();
      case CreateProfile.routeName:
        return CreateProfile.route();
      case HomeScreen.routeName:
        return HomeScreen.route();
      case ChatsScreen.routeName:
        return ChatsScreen.route();
      case GroupsScreen.routeName:
        return GroupsScreen.route();
      case NotificationsScreen.routeName:
        return NotificationsScreen.route();
      case ProfileScreen.routeName:
        return ProfileScreen.route();
      case BottomNav.routeName:
        return BottomNav.route();
      default:
        return _errorRoute();
    }
  }

  static Route _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(appBar: AppBar(title: const Text('error'))),
      settings: const RouteSettings(name: '/error'),
    );
  }
}
