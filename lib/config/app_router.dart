import 'package:flutter/material.dart';
import 'package:lynx/screens/matches/match_chats.dart';
import 'package:lynx/screens/register/register_profilepicture.dart';

import '../widgets/bottom_nav.dart';
import 'package:lynx/models/models.dart' as lynx_models;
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
      case RegisterName.routeName:
        return RegisterName.route();
      case RegisterProfilePicture.routeName:
        return RegisterProfilePicture.route();
      case RegisterBirthday.routeName:
        return RegisterBirthday.route();
      case RegisterGender.routeName:
        return RegisterGender.route();
      case RegisterLocation.routeName:
        return RegisterLocation.route();
      case RegisterOccupation.routeName:
        return RegisterOccupation.route();
      case RegisterSchool.routeName:
        return RegisterSchool.route();
      // case CreateGroup.routeName:
      //   return CreateGroup.route();
      case Activities.routeName:
        return Activities.route();
      case GroupName.routeName:
        return GroupName.route();
      case GenderPreferences.routeName:
        return GenderPreferences.route();
      case Neighborhood.routeName:
        return Neighborhood.route();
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

  static Route _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(appBar: AppBar(title: const Text('error'))),
      settings: const RouteSettings(name: '/error'),
    );
  }
}
