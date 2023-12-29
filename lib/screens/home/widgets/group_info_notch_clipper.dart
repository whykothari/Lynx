import 'package:flutter/cupertino.dart';

class NotchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final notchHeight = 0.25 * size.height;
    Path path = Path()
      ..moveTo(0, notchHeight) // Goto start
      ..lineTo(0.3 * size.width, notchHeight) // Go right
      ..quadraticBezierTo(0.3 * size.width, 0, 0.36 * size.width,
          0) // Curve to create the left side of the notch
      ..lineTo(0.64 * size.width, 0) // Go right
      ..quadraticBezierTo(0.7 * size.width, 0, 0.7 * size.width,
          notchHeight) // Curve to create the right side of the notch
      ..lineTo(size.width, notchHeight) // Go right
      ..lineTo(size.width, size.height) // Go down
      ..lineTo(0, size.height) // Go left
      ..close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
