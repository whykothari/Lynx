import 'package:flutter/material.dart';

class TextInput extends StatefulWidget {
  const TextInput(
      {required this.inputLabel,
      this.textEditController,
      this.onChanged,
      this.onSubmitted,
      this.prefixIcon,
      super.key});

  final String inputLabel;
  final TextEditingController? textEditController;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final prefixIcon;

  @override
  State<TextInput> createState() => _TextInputState();
}

class _TextInputState extends State<TextInput> {
  @override
  Widget build(BuildContext context) {
    final boxHeight = MediaQuery.of(context).size.height;
    final boxWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height / 40;
    return Container(
      child: SizedBox(
        height: boxHeight / 15,
        width: boxWidth / 1.2,
        child: TextField(
          //User text input
          controller: widget.textEditController,

          //Text style
          style: const TextStyle(color: Colors.black),

          //Input field style
          decoration: InputDecoration(
            contentPadding: EdgeInsets.fromLTRB(boxHeight / 50, 0, 0, 0),
            filled: true,
            fillColor: Colors.white,
            prefixIcon: widget.prefixIcon,
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                width: 2,
                color: Color(0xFFA89686),
              ),
              borderRadius: BorderRadius.circular(50),
            ),
            hintText: widget.inputLabel,
            hintStyle: const TextStyle(color: Colors.grey),
          ),
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
        ),
      ),
    );
  }
}
