import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SwipeUnavailableScreen extends StatelessWidget {
  const SwipeUnavailableScreen({super.key});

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
        backgroundColor: const Color(0xFFA89686),
        elevation: 0,
      ),
      body: SafeArea(
        child: Container(
          color: const Color.fromARGB(255, 206, 193, 182),
          child: const Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text('There aren\'t any groups near you currently.'),
                  Text(
                      'We are constantly onboarding new users to the platform.'),
                  Text('We\'ll be back soon with more groups to lynx tonight!'),
                ],
              ),
            ),
          ),
        ),
        //     Blurry.info(
        //   title: 'No matches to show',
        //   description: 'Keep swiping to match with other groups',
        //   displayCancelButton: false,
        //   dismissable: false,
        //   confirmButtonText: 'Start swiping',
        // ),
      ),
    );
    // return Scaffold(
    //   body: Center(
    //     child: Blurry.error(
    //       title: 'There aren\'t any groups to swipe on.',
    //       description:
    //           'We\'ll be back soon with more groups to swipe on!',
    //       confirmButtonText: 'Well notify you.',
    //       onConfirmButtonPressed: () {},
    //     ),
    //   ),
    // );
  }
}
