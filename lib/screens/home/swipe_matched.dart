import 'package:clean_dialog/clean_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lynx/blocs/blocs.dart';

class SwipeMatchedHomeScreen extends StatelessWidget {
  const SwipeMatchedHomeScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CleanDialog(
              title: 'Congrats!',
              content: 'It\'s a match!',
              backgroundColor: const Color(0XFF27ae61),
              titleTextStyle: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
              contentTextStyle:
                  const TextStyle(fontSize: 16, color: Colors.black),
              actions: [
                CleanDialogActionButtons(
                  actionTitle: 'Back to swiping',
                  textColor: Colors.green.shade900,
                  onPressed: () => context.read<SwipeBloc>().add(LoadGroups()),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
