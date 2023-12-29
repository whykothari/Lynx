// import 'package:flutter/material.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';

// class FlippableSquare extends StatefulWidget {
//   final Color frontColor;
//   final Color backColor;

//   const FlippableSquare({
//     super.key,
//     required this.frontColor,
//     required this.backColor,
//   });

//   @override
//   State<FlippableSquare> createState() => _FlippableSquareState();
// }

// class _FlippableSquareState extends State<FlippableSquare>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _animation;

//   bool _showFront = true;

//   @override
//   void initState() {
//     super.initState();

//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 500),
//     );
//     _animation = Tween<double>(begin: 0, end: 1).animate(_controller)
//       ..addListener(() {
//         setState(() {});
//       });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = 100.w;
//     return GestureDetector(
//       onTap: () {
//         _controller.reset();
//         _controller.forward();
//         _showFront = !_showFront;
//       },
//       child: Transform(
//         transform: Matrix4.identity()
//           ..setEntry(3, 2, 0.002)
//           ..rotateX(_animation.value * -3.141592),
//         alignment: Alignment.center,
//         child: Container(
//           width: screenWidth / 2,
//           height: screenWidth / 2,
//           decoration: BoxDecoration(
//             shape: BoxShape.rectangle,
//             borderRadius: BorderRadius.circular(20.0),
//           ),
//           child: Text(_showFront ? "Front" : "Back"),
//         ),
//       ),
//     );
//   }
// }
