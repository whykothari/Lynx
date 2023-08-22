import 'package:flutter/material.dart';
import 'package:blurry/blurry.dart';

class MatchUnavailableScreen extends StatelessWidget {
  const MatchUnavailableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Blurry.error(
              title: 'No matches to show',
              description: 'Keep swiping to match with other groups',
              confirmButtonText: 'Start swiping',
              onConfirmButtonPressed: () {})),
    );
  }
}
