import 'package:flutter/material.dart';

class MatchUnavailableScreen extends StatelessWidget {
  const MatchUnavailableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text('No matches to show'),
            Text('Keep swiping to match with other groups'),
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
    );
  }
}
