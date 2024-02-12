import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class MatchUnavailableScreen extends StatelessWidget {
  const MatchUnavailableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = 100.h;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        toolbarHeight: screenHeight / 10,
        title: SizedBox(
          height: screenHeight / 15,
          child: Image.asset(
            'assets/images/logo_black.png',
            fit: BoxFit.fitHeight,
          ),
        ),
        backgroundColor: const Color(0xFFD7CCB5),
        elevation: 0,
      ),
      body: SafeArea(
        child: Container(
          color: const Color(0xFFD7CCB5),
          child: const Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text('No matches to show'),
                  Text('Keep swiping to match with other groups'),
                  Padding(padding: EdgeInsets.only(top: 30)),
                  Text('Note: You must be in a group with'),
                  Text('at least 1 other person to swipe'),
                ],
              ),
              //     Blurry.info(
              //   title: 'No matches to show',
              //   description: 'Keep swiping to match with other groups',
              //   displayCancelButton: false,
              //   dismissable: false,
              //   confirmButtonText: 'Start swiping',
              // ),
            ),
          ),
        ),
      ),
    );
  }
}
