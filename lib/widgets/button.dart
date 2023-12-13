import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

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
    final buttonHeight = 100.h;
    final buttonWidth = 77.w;
    final textSize = 2.h;

    return SizedBox(
      height: buttonHeight / 15,
      width: buttonWidth / 2,
      child: ElevatedButton(
        onPressed: widget.selectHandler,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFA89686),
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
    );
  }
}
