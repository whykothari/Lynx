part of 'explore_page_bloc.dart';

abstract class ExplorePageEvent extends Equatable {
  const ExplorePageEvent();

  @override
  List<Object> get props => [];
}

class LoadExplore extends ExplorePageEvent {
  final String exploreId;

  const LoadExplore({required this.exploreId});

  @override
  List<Object> get props => [exploreId];
}

class FavoriteExplore extends ExplorePageEvent {
  final String userId;
  final String exploreId;

  const FavoriteExplore({required this.userId, required this.exploreId});

  @override
  List<Object> get props => [userId, exploreId];
}

// class BookmarkExplore extends ExplorePageEvent {
//   final String userId;
//   final String exploreId;

//   const BookmarkExplore({required this.userId, required this.exploreId});

//   @override
//   List<Object> get props => [userId, exploreId];
// }
