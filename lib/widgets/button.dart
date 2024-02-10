import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class Button extends StatefulWidget {
  final VoidCallback selectHandler;
  final String buttonLabel;

  const Button(
      {super.key, required this.selectHandler, required this.buttonLabel});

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
