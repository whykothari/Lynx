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
          centerTitle: true,
          automaticallyImplyLeading: false,
          toolbarHeight: screenHeight / 12,
          title: SizedBox(
            height: screenHeight / 15,
            child: Image.asset(
              'assets/images/logo_black.png',
              fit: BoxFit.fitHeight,
            ),
          ),
          backgroundColor: const Color(0xFFD7CCB5),
          elevation: 0,
        ),
        body: SafeArea(
          child: Stack(
              children:
                  groups.map((group) => GroupSquares(group: group)).toList()),
        ));
  }
}
