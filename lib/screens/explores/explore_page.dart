import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:get/utils.dart';
import 'package:lynx/log.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:video_player/video_player.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:lynx/models/models.dart';

class ExplorePage extends StatefulWidget {
  final Explore explore;
  const ExplorePage({
    super.key,
    required this.explore,
  });

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  VideoPlayerController? _controller;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    // if (widget.explore.mediaType == MediaType.video) {
    //   _controller = VideoPlayerController.networkUrl(
    //     Uri.parse(widget.explore.mediaUrl),
    //   )..initialize().then((_) {
    //       setState(() {});
    //     });
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildMediaContent(),
          _buildOverlayContent(),
        ],
      ),
    );
  }

  void _launchURL(String url) async {
    Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $url';
    }
  }

  Widget _buildMediaContent() {
    logger.i('Media type for current explore: ${widget.explore.mediaType}');
    if (widget.explore.mediaType == MediaType.video) {
      return _buildVideoPlayer();
    } else {
      return _buildImageDisplay();
    }
  }

  Widget _buildImageDisplay() {
    return Container(
      decoration: !widget.explore.promotion.isBlank!
          ? BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(55), // Adjust radius as needed
                topRight: Radius.circular(55), // Adjust radius as needed
              ),
              // Gold-colored border
              border: Border.all(
                color: Colors
                    .amber.shade500, // Adjust the shade for desired gold effect
                width: 5, // Adjust border thickness
              ),
              // Glossy effect
              boxShadow: [
                BoxShadow(
                  color: Colors.amber.shade100
                      .withOpacity(0.5), // Adjust color and opacity for gloss
                  spreadRadius: 2,
                  blurRadius: 8,
                  offset: const Offset(0, 3), // changes position of shadow
                ),
              ],
            )
          : null,
      child: ClipRRect(
        // Clip it to match the rounded border
        borderRadius: !widget.explore.promotion.isBlank!
            ? const BorderRadius.only(
                topLeft: Radius.circular(47), // Adjust radius as needed
                topRight: Radius.circular(47), // Adjust radius as needed
              )
            : BorderRadius.zero,
        child: CachedNetworkImage(
          imageUrl: widget.explore.mediaUrl,
          fit: BoxFit.cover,
          width: 100.h,
          height: 100.h,
          placeholder: (context, url) => LoadingWidget.black,
          errorWidget: (context, url, error) => const Icon(Icons.error),
          cacheManager: CacheManager(
            Config(
              "explore",
              // TODO: Change duration here
              stalePeriod: const Duration(days: 5),
              //one week cache period
            ),
          ),
        ),
      ),
    );
    // return Image.network(widget.explore.mediaUrl);
  }

  Widget _buildVideoPlayer() {
    return SizedBox.expand(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: 100.h,
          height: 100.h,
          child: VideoPlayer(_controller!),
        ),
      ),
    );
  }

  Widget _buildOverlayContent() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              SizedBox(height: 10.h),
              Text(
                widget.explore.name,
                style: TextStyle(
                  fontFamily: AutofillHints.name,
                  fontSize: 22.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: <Shadow>[
                    Shadow(
                      offset: const Offset(1.0, 1.0),
                      blurRadius: 5.0,
                      color: Colors.black.withOpacity(0.8),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 2.h),
              // Text(
              //   widget.explore.name,
              //   style: TextStyle(
              //     fontFamily: AutofillHints.name,
              //     fontSize: 16.sp,
              //     color: Colors.white,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
              Text(
                widget.explore.promotion,
                style: TextStyle(
                  fontFamily: AutofillHints.name,
                  fontSize: 18.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: <Shadow>[
                    Shadow(
                      offset: const Offset(1.0, 1.0),
                      blurRadius: 5.0,
                      color: Colors.black.withOpacity(0.8),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Instagram button
                  TransparentButton(
                    label: 'Instagram',
                    onTap: () => _launchURL(
                        (widget.explore.links['Instagram'] as String).isEmpty
                            ? 'https://instagram.com'
                            : widget.explore.links['Instagram']),
                  ),
                  // Website button
                  TransparentButton(
                    label: 'Page',
                    onTap: () => _launchURL(
                        (widget.explore.links['Page'] as String).isEmpty
                            ? 'https://lynxtonight.app/'
                            : widget.explore.links['Page']),
                  ),
                  // Maps button
                  TransparentButton(
                    label: 'Maps',
                    onTap: () => _launchURL(
                        (widget.explore.links['Maps'] as String).isEmpty
                            ? 'https://maps.google.com'
                            : widget.explore.links['Maps']),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8.0, vertical: 8.0),
                  child: Text(
                    widget.explore.description,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      shadows: <Shadow>[
                        Shadow(
                          offset: const Offset(1.0, 1.0),
                          blurRadius: 5.0,
                          color: Colors.black.withOpacity(0.5),
                        ),
                      ],
                    ),
                    maxLines: _isExpanded ? 10 : 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}

class TransparentButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final TextStyle? textStyle;

  const TransparentButton({
    super.key,
    required this.label,
    required this.onTap,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6.0),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: AutofillHints.name,
            fontSize: 19,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            shadows: <Shadow>[
              Shadow(
                offset: const Offset(1.0, 1.0),
                blurRadius: 5.0,
                color: Colors.black.withOpacity(0.8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
