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
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        // title: const Text("LYNX"),
        title: Image.asset('asset/images/placeholder.png'),
        backgroundColor: Color(0x00000000),
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Image.asset('assets/images/placeholder.png'),
            const Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Text(
                  "Group meetups. Simplified.",
                  // TODO: fontSize should be proportional to screen size
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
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
