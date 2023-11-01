import 'package:flutter/material.dart';
import 'package:lynx/models/models.dart';

import 'explore_page.dart';

class ExploresPlayer extends StatefulWidget {
  // final List<Location> explores;
  final List<Explore> explores;

  const ExploresPlayer({Key? key, required this.explores}) : super(key: key);

  @override
  State<ExploresPlayer> createState() => _ExploresPlayerState();
}

class _ExploresPlayerState extends State<ExploresPlayer> {
  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      itemCount: widget.explores.length,
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        return GestureDetector(
          // onTap: () {
          //   // Navigate to another screen.
          //   Navigator.push(context,
          //       MaterialPageRoute(builder: (context) => (Container())));
          // },
          // onPanUpdate: (details) {
          //   if (details.delta.dx > 0) {
          //     // Navigate to business profile.
          //     Navigator.push(context,
          //         MaterialPageRoute(builder: (context) => (Container())));
          //   }
          // },
          child: ExplorePage(
            explore: widget.explores[index],
          ),
        );
      },
    );
  }
}
