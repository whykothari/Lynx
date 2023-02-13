import 'package:flutter/material.dart';
import 'package:lynx/screens/auth/register/get_started_screen.dart';
import 'package:lynx/screens/auth/signin_screen/signin_screen.dart';

void main() {
  runApp(const LynxApp());
}

class LynxApp extends StatefulWidget {
  const LynxApp({Key? key}) : super(key: key);

  @override
  State<LynxApp> createState() => _LynxAppState();
}

class _LynxAppState extends State<LynxApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lynx',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const GetStartedScreen(),
      // home: SignIn(),
    );
  }
}
