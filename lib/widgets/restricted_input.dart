// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_pin_code_fields/flutter_pin_code_fields.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RestrictedInput extends StatefulWidget {
  final int length;
  final TextEditingController? textEditController;
  final Function(String)? onChanged;

  const RestrictedInput(
      {super.key,
      required this.length,
      this.textEditController,
      this.onChanged});

  @override
  State<RestrictedInput> createState() => _RestrictedInputState();
}

class _RestrictedInputState extends State<RestrictedInput> {
  FocusNode focusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    final boxHeight = 100.h;
    final boxWidth = 100.w;
    return SizedBox(
      height: boxHeight / 15,
      width: boxWidth / 1.1,
      child: PinCodeFields(
        controller: widget.textEditController,
        length: widget.length,
        focusNode: focusNode,
        onChange: (value) {
          print(widget.textEditController?.text);
        },
        onComplete: (value) {
          if (widget.textEditController == null) {
            print("Controller is null");
          }
        },
        keyboardType: TextInputType.number,
      ),
    );
  }
}
