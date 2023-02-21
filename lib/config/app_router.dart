import 'package:flutter/material.dart';
import 'package:lynx/screens/auth/login/code_screen.dart';

import '/screens/screens.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    print('The Route is: ${settings.name}');

    print(settings);
    switch (settings.name) {
      case '/':
        return HomeScreen.route();
      case ChatsScreen.routeName:
        return ChatsScreen.route();
      case GroupsScreen.routeName:
        return GroupsScreen.route();
      case NotificationsScreen.routeName:
        return NotificationsScreen.route();
      case ProfileScreen.routeName:
        return ProfileScreen.route();
      case GetStartedScreen.routeName:
        return GetStartedScreen.route();
      case CodeScreen.routeName:
        return CodeScreen.route();
      case RegisterScreen.routeName:
        return RegisterScreen.route();
      case CreateProfile.routeName:
        return CreateProfile.route();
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
