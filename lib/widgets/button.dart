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
    final textSize = 2.h;

    return SizedBox(
      height: 5.h,
      width: 40.w,
      child: ElevatedButton(
        onPressed: widget.selectHandler,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFD7CCB5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(3.h),
          ),
        ),
        child: Align(
          alignment: Alignment.center,
          child: Text(
            widget.buttonLabel,
            style: TextStyle(color: Colors.black, fontSize: textSize),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
