import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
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
    return CachedNetworkImage(
      imageUrl: widget.explore.mediaUrl,
      fit: BoxFit.cover,
      width: 100.h,
      height: 100.h,
      placeholder: (context, url) => LoadingWidget.black,
      errorWidget: (context, url, error) => const Icon(Icons.error),
    );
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
                widget.explore.title,
                style: TextStyle(
                  fontFamily: AutofillHints.name,
                  fontSize: 22.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                widget.explore.name,
                style: TextStyle(
                  fontFamily: AutofillHints.name,
                  fontSize: 16.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                widget.explore.promotion,
                style: TextStyle(
                  fontFamily: AutofillHints.name,
                  fontSize: 16.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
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
                    style: const TextStyle(color: Colors.white, fontSize: 18.0),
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

  const TransparentButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6.0),
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: AutofillHints.name,
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
