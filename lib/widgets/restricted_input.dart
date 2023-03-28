import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pin_code_fields/flutter_pin_code_fields.dart';

class RestrictedInput extends StatefulWidget {
  const RestrictedInput(
      {required this.length, this.textEditController, this.onChanged, Key? key})
      : super(key: key);

  final int length;
  final TextEditingController? textEditController;
  final Function(String)? onChanged;

  @override
  State<RestrictedInput> createState() => _RestrictedInputState();
}

class _RestrictedInputState extends State<RestrictedInput> {
  FocusNode focusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    final boxHeight = MediaQuery.of(context).size.height;
    final boxWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height / 40;
    return Container(
      child: SizedBox(
        height: boxHeight / 15,
        width: boxWidth / 1.1,
        child: PinCodeFields(
          autoHideKeyboard: false,
          controller: widget.textEditController,
          length: widget.length,
          focusNode: focusNode,
          onComplete: (value) => {print('')},
          keyboardType: TextInputType.number,
          onChange: widget.onChanged,
        ),
      ),
    );
  }
}
