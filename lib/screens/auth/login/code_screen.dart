import 'package:flutter/material.dart';

class CodeScreen extends StatelessWidget {
  const CodeScreen({super.key});
  static const String routeName = '/code';

  static Route route() => MaterialPageRoute(
        settings: RouteSettings(name: routeName),
        builder: (context) => CodeScreen(),
      );

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
