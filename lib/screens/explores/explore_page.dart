// ignore_for_file: public_member_api_docs, sort_constructors_first
// screens/explores_player_page.dart

import 'package:flutter/material.dart';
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

    if (widget.explore.mediaType == MediaType.video) {
      _controller = VideoPlayerController.networkUrl(
        Uri.parse(widget.explore.mediaUrl),
      )..initialize().then((_) {
          setState(() {});
        });
    }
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
    if (widget.explore.mediaType == MediaType.video) {
      return _buildVideoPlayer();
    } else {
      return _buildImageDisplay();
    }
  }

  Widget _buildImageDisplay() {
    return Image.network(
      widget.explore.mediaUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
    );
  }

  Widget _buildVideoPlayer() {
    return SizedBox.expand(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: _controller!.value.size.width,
          height: _controller!.value.size.height,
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
              SizedBox(height: MediaQuery.of(context).padding.top + 15),
              Text(
                widget.explore.title,
                style: const TextStyle(
                  fontFamily: AutofillHints.name,
                  fontSize: 30,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                widget.explore.name,
                style: const TextStyle(
                  fontFamily: AutofillHints.name,
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
              Text(
                widget.explore.promotion,
                style: const TextStyle(
                  fontFamily: AutofillHints.name,
                  fontSize: 20,
                  color: Colors.white,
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
                    onTap: () => _launchURL('https://instagram.com'),
                  ),
                  // Maps button
                  TransparentButton(
                    label: 'Maps',
                    onTap: () => _launchURL('https://maps.google.com'),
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
                    style: const TextStyle(color: Colors.white, fontSize: 20.0),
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
        padding: const EdgeInsets.all(8.0),
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: AutofillHints.name,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
