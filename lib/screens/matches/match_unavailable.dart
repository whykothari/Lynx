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
            color: const Color(0xFFD7CCB5),
            fit: BoxFit.fitHeight,
          ),
        ),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: SafeArea(
        child: Container(
          color: Colors.black,
          child: const Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    'No matches to show',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                  Text(
                    'Keep swiping to match with other groups',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                  Padding(padding: EdgeInsets.only(top: 30)),
                  Text(
                    'Note: You must be in a group with',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                  Text(
                    'at least 1 other person to swipe',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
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
