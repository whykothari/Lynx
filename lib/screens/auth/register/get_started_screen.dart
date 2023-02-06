import 'package:flutter/material.dart';
import 'package:lynx/screens/auth/register/register_screen.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({Key? key}) : super(key: key);

  @override
  _GetStartedScreenState createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lynx'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Text("Group meetups. Simplified."),
              ),
            ),
            const Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child:
                    Text("LYNX creates in person connections between groups."),
              ),
            ),
            // const Text("LYNX creates in person connections between groups."),
            Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const RegisterScreen()),
                    );
                  },
                  child: const Text("Get Started"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
