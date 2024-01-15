import 'package:flutter/cupertino.dart';

class NotchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final notchHeight = 0.25 * size.height;
    Path path = Path()
      ..moveTo(0, notchHeight) // Goto start
      ..lineTo(0.27 * size.width, notchHeight) // Go right
      ..quadraticBezierTo(
          0.32 * size.width,
          0.22 * size.height,
          0.33 * size.width,
          0.125 * size.height) // Curve to create the left side of the notch
      ..quadraticBezierTo(0.34 * size.width, 0.03 * size.height,
          0.39 * size.width, 0) // Curve to create the left side of the notch
      ..lineTo(0.61 * size.width, 0) // Go right
      ..quadraticBezierTo(
          0.66 * size.width,
          0.03 * size.height,
          0.67 * size.width,
          0.125 * size.height) // Curve to create the right side of the notch
      ..quadraticBezierTo(
          0.68 * size.width,
          0.22 * size.height,
          0.73 * size.width,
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
