// ignore_for_file: public_member_api_docs, sort_constructors_first
// screens/explores_player_page.dart

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import 'package:lynx/models/models.dart';

class ExplorePage extends StatefulWidget {
  final Explore explore;
  const ExplorePage({
    Key? key,
    required this.explore,
  }) : super(key: key);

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
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              SizedBox(height: MediaQuery.of(context).padding.top + 16),
              Text(
                widget.explore.title,
                style: const TextStyle(
                  fontFamily: AutofillHints.name,
                  fontSize: 25,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                widget.explore.name,
                style: const TextStyle(
                  fontFamily: AutofillHints.name,
                  fontSize: 15,
                  color: Colors.white,
                ),
              ),
              Text(
                widget.explore.promotion,
                style: const TextStyle(
                  fontFamily: AutofillHints.name,
                  fontSize: 15,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      // Link to Instagram
                    },
                    child: const Text('Instagram'),
                  ),
                  const SizedBox(width: 16),
                  TextButton(
                    onPressed: () {
                      // Link to Maps
                    },
                    child: const Text('Maps'),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
                child: Text(
                  widget.explore.description,
                  softWrap: _isExpanded,
                  maxLines: _isExpanded ? null : 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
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
