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
        toolbarHeight: screenHeight / 12,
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
          padding: EdgeInsets.symmetric(
            horizontal: 10.w,
          ),
          child: const Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    'There aren\'t any groups near you currently. We are constantly onboarding new users to the platform. We\'ll be back soon with more groups to lynx tonight!',
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 18,
                    ),
                  ),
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
