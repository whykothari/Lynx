import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HighlightsPlayer extends StatelessWidget {
  // final List<Location> reels;
  final List<dynamic> reels;

  const HighlightsPlayer({Key? key, required this.reels}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      itemCount: reels.length,
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            // Navigate to another screen.
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => (Container())));
          },
          onPanUpdate: (details) {
            if (details.delta.dx > 0) {
              // Navigate to business profile.
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => (Container())));
            }
          },
          child: Stack(
            children: [
              // This is a placeholder for the video.
              Container(color: Colors.grey), // Use a video player here.

              const Positioned(
                top: 40,
                right: 10,
                child: Icon(Icons.favorite, color: Colors.white),
              ),
              Positioned(
                right: 10,
                top: MediaQuery.of(context).size.height / 3,
                child: const Column(
                  children: [
                    Icon(Icons.thumb_up, color: Colors.white),
                    Text("1000",
                        style: TextStyle(color: Colors.white)), // likes count.
                    SizedBox(height: 10),
                    Icon(Icons.comment, color: Colors.white),
                  ],
                ),
              ),
              Positioned(
                bottom: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.black.withOpacity(0.5),
                  child: const Text(
                    "Top comment here",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
