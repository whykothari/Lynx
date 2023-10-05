import 'package:flutter/material.dart';
import 'package:blurry/blurry.dart';

class NotificationUnavailableScreen extends StatelessWidget {
  const NotificationUnavailableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Blurry.error(
              title: 'No notifications to show yet :)',
              description: 'Check again later',
              confirmButtonText: 'Go To Groups?',
              onConfirmButtonPressed: () {})),
    );
  }
}
