import 'package:flutter/material.dart';
import 'package:lynx/log.dart';

import '/screens/screens.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    logger.i('The Route is: ${settings.name}');
    switch (settings.name) {
      case '/':
        return SplashScreen.route();
      case SplashScreen.routeName:
        return SplashScreen.route();
      case LoginScreen.routeName:
        return LoginScreen.route();
      case Register.routeName:
        return Register.route();
      case BottomNav.routeName:
        return BottomNav.route();
      case NotificationsScreen.routeName:
        return NotificationsScreen.route();
      default:
        return _errorRoute();
    }
  }

  static Route _errorRoute() => SplashScreen.route();
}
