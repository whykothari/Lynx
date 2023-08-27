import 'package:flutter/material.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/screens/home/widgets/group_squares.dart';

class SwipeLoadedHomeScreen extends StatelessWidget {
  final SwipeLoaded state;
  const SwipeLoadedHomeScreen({
    Key? key,
    required this.state,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final groups = state.groups;

    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          centerTitle: true,
          automaticallyImplyLeading: false,
          title: SizedBox(
            height: screenHeight / 15,
            child: Image.asset(
              'assets/images/logo_black.png',
              fit: BoxFit.fitHeight,
            ),
          ),
          backgroundColor: const Color(0xFFA89686),
          elevation: 0,
        ),
        body: SafeArea(
          child: Stack(
              children:
                  groups.map((group) => GroupSquares(group: group)).toList()),
        ));
  }
}
