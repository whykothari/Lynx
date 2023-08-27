import 'package:flutter/material.dart';
import 'package:blurry/blurry.dart';

class NoActiveGroupPopup extends StatelessWidget {
  const NoActiveGroupPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
            child: Blurry.error(
                title: 'No Active Group',
                description:
                    'You must create aa group to start swiping and meet other Lynx users!',
                confirmButtonText: 'Create a group',
                onConfirmButtonPressed: () {})));
  }
}
