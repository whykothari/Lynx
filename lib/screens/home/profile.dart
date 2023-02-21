import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  static const String routeName = '/profile';

  static Route route() => MaterialPageRoute(
        settings: RouteSettings(name: routeName),
        builder: (context) => ProfileScreen(),
      );

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
