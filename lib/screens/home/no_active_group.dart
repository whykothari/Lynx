import 'package:flutter/cupertino.dart';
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
          child: const Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('You must be in a group with',
                      style: TextStyle(color: Colors.white, fontSize: 18)),
                  Text('at least 1 person to start swiping',
                      style: TextStyle(color: Colors.white, fontSize: 18)),
                  Padding(padding: EdgeInsets.only(top: 15)),
                  Text(
                    "For now, you can explore what's going",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Text(
                    "on around you!",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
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
