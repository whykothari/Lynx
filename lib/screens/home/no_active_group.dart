import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class NoActiveGroupPopup extends StatelessWidget {
  const NoActiveGroupPopup({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = 100.h;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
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
      body: const SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text('No Active Groups'),
                Text(
                    'You must create a group to start swiping to Lynx tonight!'),
                Text('Till then you ca explore whats going around you!'),
              ],
            ),
          ),
        ),
      ),
    );
    //   Scaffold(
    //       body: Center(
    //           child: Blurry.error(
    //               title: 'No Active Group',
    //               description:
    //                   'You must create aa group to start swiping and meet other Lynx users!',
    //               confirmButtonText: 'Create a group',
    //               onConfirmButtonPressed: () {},),),);
  }
}
