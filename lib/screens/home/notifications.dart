import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  static const String routeName = '/notifications';

  static Route route() => MaterialPageRoute(
        settings: RouteSettings(name: routeName),
        builder: (context) => NotificationsScreen(),
      );

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
