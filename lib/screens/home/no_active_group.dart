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
        backgroundColor: const Color(0xFFD7CCB5),
        elevation: 0,
      ),
      body: const SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text('You must be in a group with'),
                Text('at least 1 person to start swiping'),
                Padding(padding: EdgeInsets.only(top: 15)),
                Text("For now, you can explore what's going"),
                Text("on around you!"),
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
