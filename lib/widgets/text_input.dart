import 'package:flutter/material.dart';

class TextInput extends StatefulWidget {
  const TextInput(
      {required this.inputLabel,
      this.textEditController,
      this.onChanged,
      super.key});

  final String inputLabel;
  final TextEditingController? textEditController;
  final Function(String)? onChanged;

  @override
  State<TextInput> createState() => _TextInputState();
}

class _TextInputState extends State<TextInput> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: TextField(
        //User text input
        controller: widget.textEditController,

        //Text style
        style: TextStyle(color: Colors.black),

        //Input field style
        decoration: InputDecoration(
          contentPadding: EdgeInsets.all(20),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(50),
          ),
          hintText: widget.inputLabel,
          hintStyle: TextStyle(color: Colors.grey),
        ),
        onChanged: widget.onChanged,
      ),
    );
  }
}
