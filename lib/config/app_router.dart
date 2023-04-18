import 'package:flutter/material.dart';
import 'package:lynx/screens/groups/create_group/genderpreferences.dart';
import 'package:lynx/screens/groups/create_group/groupname.dart';
import 'package:lynx/screens/groups/create_group/neighborhood.dart';
import 'package:lynx/screens/register/register_gender.dart';

import '../screens/groups/create_group/activities.dart';
import '../screens/groups/create_group/create_group.dart';

import '../widgets/bottom_nav.dart';
import '/screens/screens.dart';

import 'package:lynx/screens/groups/groups.dart';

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
      case CodeScreen.routeName:
        return CodeScreen.route();
      case RegisterName.routeName:
        return RegisterName.route();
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
      case CreateGroup.routeName:
        return CreateGroup.route();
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
