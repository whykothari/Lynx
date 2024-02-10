// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:rxdart/rxdart.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/repositories.dart';

part 'explore_page_event.dart';
part 'explore_page_state.dart';

class ExplorePageBloc extends Bloc<ExplorePageEvent, ExplorePageState> {
  final ExploreRepository _exploreRepository;
  StreamSubscription? _authSubscription;
  ExplorePageBloc({
    required ExploreRepository exploreRepository,
  })  : _exploreRepository = exploreRepository,
        super(ExplorePageLoading()) {
    on<LoadExplore>(_onLoadExplore);
    on<FavoriteExplore>(_togglefavoriteExplore);
    // on<BookmarkExplore>(_toggleBookmarkExplore);
  }

  void _onLoadExplore(
    LoadExplore event,
    Emitter<ExplorePageState> emit,
  ) async {
    emit(ExplorePageLoading());
    Explore explore = await _exploreRepository.getExplore(event.exploreId);
    emit(ExplorePageLoaded(explore: explore));
  }

  void _togglefavoriteExplore(
    FavoriteExplore event,
    Emitter<ExplorePageState> emit,
  ) async {
    Explore explore;
    if (state is ExplorePageLoaded) {
      explore = (state as ExplorePageLoaded).explore;
      bool isFavorite = !explore.favoritedBy.contains(event.userId);
      explore = explore.copyWith(
          numFavorites: isFavorite
              ? explore.numFavorites + 1
              : max(explore.numFavorites - 1, 0),
          favoritedBy: isFavorite
              ? [...explore.favoritedBy, event.userId]
              : explore.favoritedBy
                  .where((userId) => userId != event.userId)
                  .toList());
      // TODO: updateFavorite to take whole of explore instead
      await _exploreRepository.updateFavorite(
          event.userId, event.exploreId, isFavorite);
      emit(ExplorePageLoaded(explore: explore));
    } else {
      return;
    }
  }

  // void _toggleBookmarkExplore(
  //   BookmarkExplore event,
  //   Emitter<ExplorePageState> emit,
  // ) async {
  //   Explore explore;
  //   if (state is ExplorePageLoaded) {
  //     explore = (state as ExplorePageLoaded).explore;
  //     bool isBookmarked = !explore.bookmarkedBy.contains(event.userId);
  //     explore = explore.copyWith(
  //         bookmarkedBy: isBookmarked
  //             ? [...explore.bookmarkedBy, event.userId]
  //             : explore.bookmarkedBy
  //                 .where((userId) => userId != event.userId)
  //                 .toList());
  //     await _exploreRepository.bookmarkExplore(
  //         event.userId, event.exploreId, isBookmarked);
  //     emit(ExplorePageLoaded(explore: explore));
  //   } else {
  //     return;
  //   }
  // }

  @override
  Future<void> close() async {
    _authSubscription?.cancel();
    super.close();
  }
}
