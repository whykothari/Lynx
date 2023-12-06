import 'package:flutter/material.dart';

class MatchUnavailableScreen extends StatelessWidget {
  const MatchUnavailableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
              backgroundColor: const Color(0xFFA89686),
              title: Text(
                'Matches',
              ),
            ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('No matches to show',
            textAlign: TextAlign.center),
            Text('Keep swiping to match with other groups',
            textAlign: TextAlign.center),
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
