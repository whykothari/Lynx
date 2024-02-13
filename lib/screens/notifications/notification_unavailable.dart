import 'package:flutter/material.dart';
import 'package:blurry/blurry.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class NotificationUnavailableScreen extends StatelessWidget {
  const NotificationUnavailableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFD7CCB5),
        automaticallyImplyLeading: false,
        title: const Text(
          'Notifications',
          style: TextStyle(
              color: Colors.black, fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50),
        child: Center(
            child: Blurry.info(
          title: 'No notifications',
          description: 'Check again later',
          descriptionTextStyle: const TextStyle(
              color: Colors.black, fontSize: 18, fontWeight: FontWeight.normal),
          confirmButtonText: 'Go Back',
          onConfirmButtonPressed: () => Navigator.of(context).pop(),
          popupHeight: 20.h,
          displayCancelButton: false,
        )),
      ),
    );
  }
}
