import 'package:flutter/material.dart';

class LoadingWidget extends CircularProgressIndicator {
  const LoadingWidget._()
      : super(
          color: const Color(0xFFD7CCB5),
        );
  static final white = Container(
      color: Colors.white, child: const Center(child: LoadingWidget._()));
  static final black = Container(
      color: Colors.black, child: const Center(child: LoadingWidget._()));
}
