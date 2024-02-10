import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:get/utils.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/log.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:video_player/video_player.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:lynx/models/models.dart';

class ExplorePage extends StatefulWidget {
  // final Explore explore;
  const ExplorePage({
    super.key,
    // required this.explore,
  });

  static Widget explorePage({required Explore explore}) {
    return BlocProvider<ExplorePageBloc>(
      create: (context) => ExplorePageBloc(
        exploreRepository: context.read<ExploreRepository>(),
      )..add(LoadExplore(exploreId: explore.id)),
      child: const ExplorePage(),
    );
  }

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  VideoPlayerController? _controller;
  // bool _isFavorite = false;
  // bool _isBookmarked = false;
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = false;
    // if (BlocProvider.of<ProfileBloc>(context).state is ProfileLoaded) {
    //   String userId =
    //       (BlocProvider.of<ProfileBloc>(context).state as ProfileLoaded)
    //           .user
    //           .id!;
    //   _isFavorite = state.explore.favoritedBy.contains(userId);
    //   // _isBookmarked = widget.explore.bookmarkedBy.contains(userId);
    // } else {
    //   _isFavorite = false;
    //   _isBookmarked = false;
    // }
    // if (widget.explore.mediaType == MediaType.video) {
    //   _controller = VideoPlayerController.networkUrl(
    //     Uri.parse(widget.explore.mediaUrl),
    //   )..initialize().then((_) {
    //       setState(() {});
    //     });
    // }
  }

  bool _isFavorite(List<String> favoritedBy) {
    if (BlocProvider.of<ProfileBloc>(context).state is ProfileLoaded) {
      String userId =
          (BlocProvider.of<ProfileBloc>(context).state as ProfileLoaded)
              .user
              .id!;
      return favoritedBy.contains(userId);
    } else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExplorePageBloc, ExplorePageState>(
      builder: (ct, st) {
        if (st is ExplorePageLoading) {
          return LoadingWidget.black;
        } else if (st is ExplorePageLoaded) {
          return Scaffold(
            body: Stack(
              children: [
                _buildMediaContent(ct, st),
                _buildOverlayContent(ct, st),
              ],
            ),
          );
        } else if (st is ExplorePageUnavailable) {
          return Scaffold(
            body: Center(
              child: Column(
                children: [
                  const Text("This explore is unavailable."),
                  Button(
                    buttonLabel: "Back",
                    selectHandler: () =>
                        context.read<ExploreBloc>().add(LoadExplores()),
                  ),
                ],
              ),
            ),
          );
        } else if (st is ExplorePageError) {
          return const Scaffold(
            body: Center(
              child: Text('This explore has been deleted.'),
            ),
          );
        } else {
          return LoadingWidget.black;
        }
      },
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

  Widget _buildMediaContent(BuildContext context, ExplorePageLoaded state) {
    logger.i('Media type for current explore: ${state.explore.mediaType}');
    // if (widget.explore.mediaType == MediaType.video) {
    //   return _buildVideoPlayer();
    // } else {
    return _buildImageDisplay(state.explore);
    // }
  }

  Widget _buildImageDisplay(Explore explore) {
    return Container(
      decoration: !explore.promotion.isBlank!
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
        borderRadius: !explore.promotion.isBlank!
            ? const BorderRadius.only(
                topLeft: Radius.circular(47), // Adjust radius as needed
                topRight: Radius.circular(47), // Adjust radius as needed
              )
            : BorderRadius.zero,
        child: CachedNetworkImage(
          imageUrl: explore.mediaUrl,
          fit: BoxFit.cover,
          width: 100.h,
          height: 100.h,
          placeholder: (context, url) => LoadingWidget.black,
          errorWidget: (context, url, error) => const Icon(Icons.error),
          cacheManager: CacheManager(
            Config(
              "explore",
              // TODO: Change duration here
              stalePeriod: const Duration(days: 7),
              //one week cache period
            ),
          ),
        ),
      ),
    );
    // return Image.network(widget.explore.mediaUrl);
  }

  // Widget _buildVideoPlayer() {
  //   return SizedBox.expand(
  //     child: FittedBox(
  //       fit: BoxFit.cover,
  //       child: SizedBox(
  //         width: 100.h,
  //         height: 100.h,
  //         child: VideoPlayer(_controller!),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildOverlayContent(BuildContext context, ExplorePageLoaded state) {
    bool _isFav = _isFavorite(state.explore.favoritedBy);
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              SizedBox(height: 4.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ExploreTextButton(
                    label: 'Explore',
                    onTap: () =>
                        context.read<ExploreBloc>().add(LoadExplores()),
                    isSelected: (BlocProvider.of<ExploreBloc>(context).state
                        is ExploreLoaded),
                  ),
                  ExploreTextButton(
                    label: 'Favorites',
                    onTap: () =>
                        context.read<ExploreBloc>().add(LoadFavorites()),
                    isSelected: BlocProvider.of<ExploreBloc>(context).state
                        is FavoritesLoaded,
                  ),
                  // ExploreTextButton(
                  //   label: 'Bookmarks',
                  //   onTap: () =>
                  //       context.read<ExploreBloc>().add(LoadBookmarks()),
                  //   isSelected: BlocProvider.of<ExploreBloc>(context).state
                  //       is BookmarksLoaded,
                  // ),
                ],
              ),
              Text(
                state.explore.name,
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
              if (!state.explore.promotion.isBlank!)
                Text(
                  state.explore.promotion,
                  style: TextStyle(
                    fontFamily: AutofillHints.name,
                    fontSize: 16.sp,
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
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Column(
                    children: [
                      ActionIconButton(
                        icon: _isFav
                            ? Icons.favorite
                            : Icons.favorite_border_outlined,
                        label: state.explore.numFavorites.toString(),
                        isFilled: _isFav,
                        onTap: () => context.read<ExplorePageBloc>().add(
                              FavoriteExplore(
                                  userId: (context.read<ProfileBloc>().state
                                          as ProfileLoaded)
                                      .user
                                      .id!,
                                  exploreId: state.explore.id),
                            ),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Instagram button
                  TransparentButton(
                    label: 'Instagram',
                    onTap: () => _launchURL(
                        (state.explore.links['Instagram'] as String).isEmpty
                            ? 'https://instagram.com'
                            : state.explore.links['Instagram']),
                  ),
                  // Website button
                  TransparentButton(
                    label: 'Page',
                    onTap: () => _launchURL(
                        (state.explore.links['Page'] as String).isEmpty
                            ? 'https://lynxtonight.app/'
                            : state.explore.links['Page']),
                  ),
                  // Maps button
                  TransparentButton(
                    label: 'Maps',
                    onTap: () => _launchURL(
                        (state.explore.links['Maps'] as String).isEmpty
                            ? 'https://maps.google.com'
                            : state.explore.links['Maps']),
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
                    state.explore.description,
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

class ExploreTextButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final TextStyle? textStyle;
  final bool isSelected;

  const ExploreTextButton({
    super.key,
    required this.label,
    required this.onTap,
    this.textStyle,
    required this.isSelected,
  });

  @override
  State<ExploreTextButton> createState() => _ExploreTextButtonState();
}

class _ExploreTextButtonState extends State<ExploreTextButton> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: widget.isSelected ? Colors.grey : Colors.white,
        textStyle: TextStyle(
          fontFamily: AutofillHints.name,
          fontSize: 15.sp,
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
      onPressed: widget.onTap,
      child: Text(widget.label),
    );
  }
}

class ActionIconButton extends StatelessWidget {
  // For action buttons like Favorite, Like, Comment, Unlike, etc.
  final IconData icon;
  final String? label;
  final VoidCallback onTap;
  final bool isFilled;

  const ActionIconButton({
    super.key,
    required this.icon,
    this.label,
    required this.onTap,
    this.isFilled = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 35.0,
            ),
            if (label != null)
              Container(
                padding: const EdgeInsets.fromLTRB(4.0, 0.0, 4.0, 0.0),
                child: Text(
                  label!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
