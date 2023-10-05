import 'package:flutter/material.dart';

import '../screens/groups/groups.dart';
import '/screens/screens.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    print('The Route is: ${settings.name}');
    switch (settings.name) {
      case '/':
        return SplashScreen.route();
      case SplashScreen.routeName:
        return SplashScreen.route();
      case LoginScreen.routeName:
        return LoginScreen.route();
      // case CodeScreen.routeName:
      //   return CodeScreen.route();
      // case CreateGroup.routeName:
      //   return CreateGroup.route();
      case PlanTonight.routeName:
        return PlanTonight.route();
      case GroupName.routeName:
        return GroupName.route();
      case City.routeName:
        return City.route();
      case Register.routeName:
        return Register.route();
      case BottomNav.routeName:
        return BottomNav.route();
      // case MatchesChatScreen.routeName:
      //   return MatchesChatScreen.route(
      //     match: (settings.arguments as Map<String, dynamic>)['match']
      //         as lynx_models.Match,
      //     user: (settings.arguments as Map<String, dynamic>)['user']
      //         as lynx_models.User,
      //   );
      default:
        return _errorRoute();
    }
  }

  static Route _errorRoute() => SplashScreen.route();
}
