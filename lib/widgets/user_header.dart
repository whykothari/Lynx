import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class UserHeader extends StatelessWidget {
  final String userName;

  const UserHeader({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    Color goldColor = const Color(0xffD4AF37); // Custom gold color

    return Container(
      height: 12.h,
      width: double.infinity,
      color: goldColor,
      child: Center(
        child: Text(
          userName,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
