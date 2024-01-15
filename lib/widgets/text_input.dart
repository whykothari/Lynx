import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class TextInput extends StatefulWidget {
  const TextInput(
      {required this.inputLabel,
      this.textEditController,
      this.onChanged,
      this.onSubmitted,
      this.prefixIcon,
      this.suffixIcon,
      this.keyboardType,
      super.key});

  final String inputLabel;
  final TextEditingController? textEditController;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;

  @override
  State<TextInput> createState() => _TextInputState();
}

class _TextInputState extends State<TextInput> {
  @override
  Widget build(BuildContext context) {
    FocusNode focusNode = FocusNode();
    final boxHeight = 100.h;
    final boxWidth = 100.w;
    return SizedBox(
      height: boxHeight / 15,
      width: boxWidth / 1.2,
      child: TextField(
        //User text input
        controller: widget.textEditController,
        focusNode: focusNode,

        //Text style
        style: const TextStyle(color: Colors.black),

        //Input field style
        decoration: InputDecoration(
          contentPadding: EdgeInsets.fromLTRB(boxHeight / 50, 0, 0, 0),
          filled: true,
          fillColor: Colors.white,
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.suffixIcon,
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              width: 2,
              color: Color(0xFFD7CCB5),
            ),
            borderRadius: BorderRadius.circular(50),
          ),
          // hintText: widget.inputLabel,
          labelText: widget.inputLabel,
          hintStyle: const TextStyle(color: Colors.grey),
        ),
        onChanged: widget.onChanged,
        onSubmitted: widget.onSubmitted,
        keyboardType: widget.keyboardType,
        onTapOutside: (event) => focusNode.unfocus(),
      ),
    );
  }
}
