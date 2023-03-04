import 'package:flutter/material.dart';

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
    final buttonHeight = MediaQuery.of(context).size.height;
    final buttonWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height / 40;

    return Container(
      child: SizedBox(
        height: buttonHeight / 15,
        width: buttonWidth / 2,
        child: ElevatedButton(
          onPressed: widget.selectHandler,
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFFA89686),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
          ),
          child: Align(
            alignment: Alignment.center,
            child: Text(
              widget.buttonLabel,
              style: TextStyle(color: Colors.white, fontSize: textSize),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
