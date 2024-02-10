import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';

import 'package:lynx/models/models.dart';

import 'explore_page.dart';

// class ExploresPlayer extends StatelessWidget {
//   // final List<Location> explores;
//   final List<Explore> explores;
//   const ExploresPlayer({super.key, required this.explores});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: PageView.builder(
//         scrollDirection: Axis.vertical,
//         itemBuilder: (context, index) {
//           // Assuming you have a list of venues to swipe through
//           return VenuePage(explore: explores[index]);
//         },
//       ),
//     );
//   }
// }

// class VenuePage extends StatefulWidget {
//   final Explore explore;
//   const VenuePage({super.key, required this.explore});

//   @override
//   _VenuePageState createState() => _VenuePageState();
// }

// class _VenuePageState extends State<VenuePage> {
//   bool isExpanded = false;

//   void _launchURL(String url) async {
//     Uri uri = Uri.parse(url);
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri);
//     } else {
//       throw 'Could not launch $url';
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Positioned.fill(
//           child: Image.network(
//             widget.explore.mediaUrl, // Replace with your asset
//             fit: BoxFit.cover,
//             errorBuilder: (BuildContext context, Object exception,
//                 StackTrace? stackTrace) {
//               return const Text(
//                   'Your error widget...'); // Error widget to show if the image fails to load
//             },
//             loadingBuilder: (BuildContext context, Widget child,
//                 ImageChunkEvent? loadingProgress) {
//               if (loadingProgress == null) return child;
//               return Center(
//                 child: CircularProgressIndicator(
//                   value: loadingProgress.expectedTotalBytes != null
//                       ? loadingProgress.cumulativeBytesLoaded /
//                           loadingProgress.expectedTotalBytes!
//                       : null,
//                 ),
//               );
//             },
//           ),
//         ),
//         Positioned.fill(
//           child: Container(
//             color: Colors.black.withOpacity(0.5),
//           ),
//         ),
//         SafeArea(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(
//                 child:
//                     Container(), // This is just to push your content to the bottom of the screen
//               ),
//               const Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16.0),
//                 child: Text(
//                   'LYNX TONIGHT',
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 24.0,
//                       fontWeight: FontWeight.bold),
//                 ),
//               ),
//               const Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16.0),
//                 child: Text(
//                   'Bar Belly\n\$1 oysters, drink specials + fries',
//                   style: TextStyle(color: Colors.white, fontSize: 16.0),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   // Instagram button
//                   TransparentButton(
//                     label: 'Instagram',
//                     onTap: () => _launchURL('https://instagram.com'),
//                   ),
//                   // Maps button
//                   TransparentButton(
//                     label: 'Maps',
//                     onTap: () => _launchURL('https://maps.google.com'),
//                   ),
//                 ],
//               ),
//               GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     isExpanded = !isExpanded;
//                   });
//                 },
//                 child: AnimatedContainer(
//                   duration: const Duration(milliseconds: 200),
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 8.0, vertical: 8.0),
//                   child: Text(
//                     widget.explore.description,
//                     style: const TextStyle(color: Colors.white, fontSize: 14.0),
//                     maxLines: isExpanded ? 10 : 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

class ExploresPlayer extends StatefulWidget {
  final int index;
  final List<Explore> explores;

  const ExploresPlayer({super.key, required this.explores, this.index = 0});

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
        index = widget.index + index;
        return ExplorePage.explorePage(explore: widget.explores[index]);
      },
    );
  }
}
