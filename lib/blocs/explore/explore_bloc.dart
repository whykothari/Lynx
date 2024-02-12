// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:rxdart/rxdart.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/repositories.dart';

part 'explore_event.dart';
part 'explore_state.dart';

class ExploreBloc extends Bloc<ExploreEvent, ExploreState> {
  final AuthBloc _authBloc;
  final ExploreRepository _exploreRepository;
  // StreamSubscription? _authSubscription;
  ExploreBloc({
    required ExploreRepository exploreRepository,
    required AuthBloc authBloc,
  })  : _exploreRepository = exploreRepository,
        _authBloc = authBloc,
        super(ExploreLoading()) {
    on<LoadExplores>(_onLoadExplores);
    on<LoadFavorites>(_onLoadFavorites);
    // on<LoadBookmarks>(_onLoadBookmarks);
    on<UpdateExplores>(_onUpdateExplores);
    on<UpdateFavorites>(_onUpdateFavorites);
    // on<UpdateBookmarks>(_onUpdateBookmarks);

    // _authSubscription = _authBloc.stream.listen((state) {
    //   if (state is AuthUserChanged && state.user != null) {
    //     add(LoadExplores());
    //   }
    // });
  }

  Future<void> _onLoadExplores(
    LoadExplores event,
    Emitter<ExploreState> emit,
  ) async {
    if (state is ExploreLoaded) {
      return;
    }
    // if (_authBloc.state.status == AuthStatus.authenticated) {
    emit(ExploreLoading());
    final explores = await _exploreRepository.getExplores();
    final advertizedExplores = await _exploreRepository.getAdvertizedExplores();

    // final combinedStream = Rx.combineLatest2(
    //   exploresStream,
    //   advertizedExploresStream,
    // (List<Explore> explores, List<Explore> advertizedExplores) {
    explores.shuffle();
    advertizedExplores.shuffle();
    final List<Explore> combinedList = [];
    for (int i = 0, exploreIndex = 0, advertizedIndex = 0;
        exploreIndex < explores.length;
        i++) {
      if (i % 3 == 0) {
        combinedList.add(advertizedExplores[advertizedIndex]);
        advertizedIndex = (advertizedIndex + 1) % advertizedExplores.length;
      } else {
        combinedList.add(explores[exploreIndex]);
        exploreIndex++;
      }
    }
    emit(ExploreLoaded(explores: combinedList));
    //   },
    // );
    // List<Explore> exploreLost = combinedStream.toList();

    // ((exploreList) {
    //   add(UpdateExplores(explores: exploreList));
    // });
    // } else {
    //   emit(ExploreUnavailable());
    // }
  }

  Future<void> _onLoadFavorites(
    LoadFavorites event,
    Emitter<ExploreState> emit,
  ) async {
    if (state is FavoritesLoaded) {
      return;
    }
    if (_authBloc.state.status == AuthStatus.authenticated) {
      emit(ExploreLoading());
      String userId = _authBloc.state.user!.id!;
      List<Explore> explores = await _exploreRepository.getFavorites(userId);
      if (explores.isNotEmpty) {
        emit(FavoritesLoaded(explores: explores));
      } else {
        emit(FavoritesUnavailable());
      }
      // _exploreRepository.getFavorites(userId).listen((exploreList) {
      //   add(UpdateFavorites(explores: exploreList));
      // });
    } else {
      emit(FavoritesUnavailable());
    }
  }

  // Future<void> _onLoadBookmarks(
  //   LoadBookmarks event,
  //   Emitter<ExploreState> emit,
  // ) async {
  //   if (state is BookmarksLoaded) {
  //     return;
  //   }
  //   if (_authBloc.state.status == AuthStatus.authenticated) {
  //     emit(ExploreLoading());
  //     String userId = _authBloc.state.user!.id!;
  //     List<Explore> explore = await _exploreRepository.getBookmarks(userId);
  //     emit(BookmarksLoaded(explores: explore));
  //     // _exploreRepository.getBookmarks(userId).listen((exploreList) {
  //     //   add(UpdateBookmarks(explores: exploreList));
  //     // });
  //   } else {
  //     emit(BookmarksUnavailable());
  //   }
  // }

  // void _togglefavoriteExplore(
  //   FavoriteExplore event,
  //   Emitter<ExploreState> emit,
  // ) async {
  //   int index;
  //   List<Explore> updatedExplores;
  //   if (state is FavoritesLoaded) {
  //     index = (state as FavoritesLoaded).index;
  //     updatedExplores = List.from((state as FavoritesLoaded).explores);
  //   } else if (state is BookmarksLoaded) {
  //     index = (state as BookmarksLoaded).index;
  //     updatedExplores = List.from((state as BookmarksLoaded).explores);
  //   } else if (state is ExploreLoaded) {
  //     index = (state as ExploreLoaded).index;
  //     updatedExplores = List.from((state as ExploreLoaded).explores);
  //   } else {
  //     return;
  //   }
  //   Explore explore = updatedExplores[index];
  //   bool isFavorite = !explore.favoritedBy.contains(event.userId);
  //   await _exploreRepository.updateFavorite(
  //       event.userId, event.exploreId, isFavorite);
  //   updatedExplores[index] = updatedExplores[index].copyWith(
  //       numFavorites: isFavorite
  //           ? updatedExplores[index].numFavorites + 1
  //           : max(updatedExplores[index].numFavorites - 1, 0),
  //       favoritedBy: isFavorite
  //           ? [...updatedExplores[index].favoritedBy, event.userId]
  //           : updatedExplores[index]
  //               .favoritedBy
  //               .where((userId) => userId != event.userId)
  //               .toList());
  //   if (state is FavoritesLoaded) {
  //     emit(FavoritesLoaded(index: index, explores: updatedExplores));
  //   } else if (state is BookmarksLoaded) {
  //     emit(BookmarksLoaded(index: index, explores: updatedExplores));
  //   } else if (state is ExploreLoaded) {
  //     emit(ExploreLoaded(index: index, explores: updatedExplores));
  //   }
  // }

  // void _toggleBookmarkExplore(
  //   BookmarkExplore event,
  //   Emitter<ExploreState> emit,
  // ) async {
  //   int index;
  //   List<Explore> updatedExplores;
  //   if (state is FavoritesLoaded) {
  //     index = (state as FavoritesLoaded).index;
  //     updatedExplores = List.from((state as FavoritesLoaded).explores);
  //   } else if (state is BookmarksLoaded) {
  //     index = (state as BookmarksLoaded).index;
  //     updatedExplores = List.from((state as BookmarksLoaded).explores);
  //   } else if (state is ExploreLoaded) {
  //     index = (state as ExploreLoaded).index;
  //     updatedExplores = List.from((state as ExploreLoaded).explores);
  //   } else {
  //     return;
  //   }
  //   Explore explore = updatedExplores[index];
  //   bool isBookmarked = !explore.favoritedBy.contains(event.userId);
  //   await _exploreRepository.bookmarkExplore(
  //       event.userId, event.exploreId, isBookmarked);
  //   updatedExplores[index] = updatedExplores[index].copyWith(
  //       bookmarkedBy: isBookmarked
  //           ? [...updatedExplores[index].bookmarkedBy, event.userId]
  //           : updatedExplores[index]
  //               .bookmarkedBy
  //               .where((userId) => userId != event.userId)
  //               .toList());
  //   if (state is FavoritesLoaded) {
  //     emit(FavoritesLoaded(index: index, explores: updatedExplores));
  //   } else if (state is BookmarksLoaded) {
  //     emit(BookmarksLoaded(index: index, explores: updatedExplores));
  //   } else if (state is ExploreLoaded) {
  //     emit(ExploreLoaded(index: index, explores: updatedExplores));
  //   }
  // }

  // void _onUpdateExplore(
  //   UpdateExplore event,
  //   Emitter<ExploreState> emit,
  // ) async {
  //   print(event);
  //   if (state is ExploreLoaded) {
  //     final int index = (state as ExploreLoaded).index;
  //     await _exploreRepository.updateFavorite(
  //         event.userId, event.exploreId, event.isFavorite);
  //     List<Explore> updatedExplores = (state as ExploreLoaded).explores;
  //     updatedExplores[index] = updatedExplores[index].copyWith(
  //         numFavorites: event.isFavorite
  //             ? updatedExplores[index].numFavorites + 1
  //             : updatedExplores[index].numFavorites - 1,
  //         favoritedBy: event.isFavorite
  //             ? [...updatedExplores[index].favoritedBy, event.userId]
  //             : updatedExplores[index]
  //                 .favoritedBy
  //                 .where((userId) => userId != event.userId)
  //                 .toList());
  //     emit(ExploreLoaded(index: index, explores: updatedExplores));
  //   }
  // }

  void _onUpdateExplores(
    UpdateExplores event,
    Emitter<ExploreState> emit,
  ) {
    if (event.explores.isEmpty) {
      emit(ExploreUnavailable());
    } else {
      emit(ExploreLoaded(explores: event.explores));
    }
  }

  void _onUpdateFavorites(
    UpdateFavorites event,
    Emitter<ExploreState> emit,
  ) {
    if (event.explores.isEmpty) {
      emit(FavoritesUnavailable());
    } else {
      emit(FavoritesLoaded(explores: event.explores));
    }
  }

  // void _onUpdateBookmarks(
  //   UpdateBookmarks event,
  //   Emitter<ExploreState> emit,
  // ) {
  //   if (event.explores.isEmpty) {
  //     emit(BookmarksUnavailable());
  //   } else {
  //     emit(BookmarksLoaded(explores: event.explores));
  //   }
  // }

  @override
  Future<void> close() async {
    // _authSubscription?.cancel();
    super.close();
  }
}
