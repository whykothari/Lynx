import 'package:flutter/material.dart';

class UserHeader extends StatelessWidget {
  final String userName;

  UserHeader({required this.userName});

  @override
  Widget build(BuildContext context) {
    Color goldColor = Color(0xffD4AF37); // Custom gold color

    return Container(
      height: MediaQuery.of(context).size.height * 0.12,
      width: double.infinity,
      color: goldColor,
      child: Center(
        child: Text(
          userName,
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

