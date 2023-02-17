import 'package:flutter/material.dart';

import '/screens/screens.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    print('The Route is: ${settings.name}');

    print(settings);
    switch (settings.name) {
      case '/':
        return GetStartedScreen.route();
      case GetStartedScreen.routeName:
        return GetStartedScreen.route();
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
      builder: (_) => Scaffold(appBar: AppBar(title: Text('error'))),
      settings: RouteSettings(name: '/error'),
    );
  }
}
