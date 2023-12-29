import 'package:flutter/material.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/screens/home/widgets/group_squares.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SwipeLoadedHomeScreen extends StatelessWidget {
  final SwipeLoaded state;
  const SwipeLoadedHomeScreen({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = 100.h;
    final groups = state.groups;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        toolbarHeight: 10.h,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: SizedBox(
          height: 7.h,
          child: Image.asset(
            'assets/images/logo_black.png',
            color: const Color(0xFFD7CCB5),
            fit: BoxFit.fitHeight,
          ),
        ),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: Stack(
          children: groups.map((group) => GroupSquares(group: group)).toList()),
    );
  }
}
