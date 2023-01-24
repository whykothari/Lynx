import 'package:flutter/material.dart';

import 'package:lynx/screens/auth/profile/profile_screen.dart';

class Button extends StatefulWidget {
  const Button(this.selectHandler, this.buttonLabel, {super.key});

  final VoidCallback selectHandler;
  final String buttonLabel;

  @override
  State<Button> createState() => _ButtonState();
}

class _ButtonState extends State<Button> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Center(
        child: ElevatedButton(
          onPressed: widget.selectHandler,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.yellow.shade100,
          ),
          child: Align(
            alignment: Alignment.center,
            child: Text(
              widget.buttonLabel,
              style: TextStyle(color: Colors.black),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
