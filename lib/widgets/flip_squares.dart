import 'package:flutter/material.dart';

class FlippableSquare extends StatefulWidget {
  final Color frontColor;
  final Color backColor;

  const FlippableSquare({
    Key? key,
    required this.frontColor,
    required this.backColor,
  }) : super(key: key);

  @override
  _FlippableSquareState createState() => _FlippableSquareState();
}

class _FlippableSquareState extends State<FlippableSquare>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  bool _showFront = true;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller)
      ..addListener(() {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;
    return GestureDetector(
      onTap: () {
        _controller.reset();
        _controller.forward();
        _showFront = !_showFront;
      },
      child: Transform(
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.002)
          ..rotateX(_animation.value * -3.141592),
        alignment: Alignment.center,
        child: Container(
          width: screenWidth / 2,
          height: screenWidth / 2,
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Container(
            child: _showFront ? Text("Front") : Text("Back"),
          ),
        ),
      ),
    );
  }
}
