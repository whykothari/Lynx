import 'package:flutter/material.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart' as lynx_models;
import 'package:responsive_sizer/responsive_sizer.dart';

import 'widgets/match_card.dart';

class MatchListScreen extends StatelessWidget {
  final MatchLoaded state;
  final Function(bool) switchScreen;
  final Function(lynx_models.Match) selectMatchChat;
  const MatchListScreen({
    super.key,
    required this.state,
    required this.switchScreen,
    required this.selectMatchChat,
  });

  @override
  Widget build(BuildContext context) {
    final List<lynx_models.Match> matches = state.matches;
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFFD7CCB5),
            border: Border(
              bottom: BorderSide(
                color: Color(0xFFD7CCB5), // Color of the bottom border
                // width: 2.0, // Thickness of the border
              ),
            ),
          ),
          child: AppBar(
            // toolbarHeight: 20.h,
            centerTitle: true,
            backgroundColor: Colors.black,
            automaticallyImplyLeading: false,
            title: const Text(
              'Matches',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            // actions: <Widget>[
            //   IconButton(
            //     icon: const Icon(Icons.menu),
            //     color: Colors.black,
            //     onPressed: () {
            //       // Handle the menu button action
            //     },
            //   ),
            // ],
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: matches.length,
              itemBuilder: (context, index) {
                return GroupMatchCard(
                  match: matches[index],
                  switchScreen: switchScreen,
                  selectMatchChat: selectMatchChat,
                );
              },
            ),
          ),
          if (matches.length < 3)
            SizedBox(
              height: 30.h,
              child: Column(
                children: [
                  const Icon(Icons.swipe_right,
                      color: Colors.white38, size: 60),
                  SizedBox(height: 1.h),
                  const Text(
                    'Swipe More',
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
    // return Scaffold(
    //   body: Column(
    //     children: [
    //       Container(
    //         height: 13.h,
    //         color: headerColor,
    //         padding: const EdgeInsets.symmetric(horizontal: 16),
    //         child: const Stack(
    //           alignment: Alignment.center,
    //           children: [
    //             Row(
    //               mainAxisAlignment: MainAxisAlignment.end,
    //               children: [
    //                 Text(
    //                   '...',
    //                   style: TextStyle(
    //                     color: Colors.white,
    //                     fontSize: 30,
    //                     fontWeight: FontWeight.bold,
    //                   ),
    //                 ),
    //               ],
    //             ),
    //             Align(
    //               alignment: Alignment(0, 0.6),
    //               child: Text(
    //                 'Matches',
    //                 style: TextStyle(
    //                   color: Colors.white,
    //                   fontSize: 38.85,
    //                   fontWeight: FontWeight.bold,
    //                 ),
    //               ),
    //             ),
    //           ],
    //         ),
    //       ),
    //       const SizedBox(height: 16),
    //       // Padding(
    //       //   padding: const EdgeInsets.symmetric(horizontal: 16),
    //       //   child: //TODO: Use a search bar widget here instead
    //       //       TextField(
    //       //     decoration: InputDecoration(
    //       //       hintText: 'Search',
    //       //       hintStyle: const TextStyle(color: headerColor),
    //       //       prefixIcon: const Icon(
    //       //         Icons.search,
    //       //         color: headerColor,
    //       //       ),
    //       //       filled: true,
    //       //       fillColor: headerColor.withOpacity(0.1),
    //       //       border: OutlineInputBorder(
    //       //         borderRadius: BorderRadius.circular(30),
    //       //         borderSide: const BorderSide(color: Color(0xFFD7CCB5)),
    //       //       ),
    //       //     ),
    //       //   ),
    //       // ),
    //       const SizedBox(height: 16),
    //       Expanded(
    //         child: ListView.builder(
    //           padding: const EdgeInsets.all(16),
    //           itemCount: matches.length,
    //           itemBuilder: (context, index) {
    //             return GroupMatchCard(
    //               match: matches[index],
    //               switchScreen: switchScreen,
    //               selectMatchChat: selectMatchChat,
    //             );
    //           },
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }
}
