part of 'explore_bloc.dart';

abstract class ExploreEvent extends Equatable {
  const ExploreEvent();

  @override
  List<Object> get props => [];
}

class LoadExplores extends ExploreEvent {}

class LoadFavorites extends ExploreEvent {}

// class LoadBookmarks extends ExploreEvent {}

// class UpdateExplore extends ExploreEvent {
//   final String userId;
//   final String exploreId;
//   final bool isFavorite;

//   const UpdateExplore(
//       {required this.userId,
//       required this.exploreId,
//       required this.isFavorite});

//   @override
//   List<Object> get props => [userId, exploreId, isFavorite];
// }

// class FavoriteExplore extends ExploreEvent {
//   final String userId;
//   final String exploreId;

//   const FavoriteExplore({required this.userId, required this.exploreId});

//   @override
//   List<Object> get props => [userId, exploreId];
// }

// class BookmarkExplore extends ExploreEvent {
//   final String userId;
//   final String exploreId;

//   const BookmarkExplore({required this.userId, required this.exploreId});

//   @override
//   List<Object> get props => [userId, exploreId];
// }

class UpdateExplores extends ExploreEvent {
  final List<Explore> explores;

  const UpdateExplores({required this.explores});

  @override
  List<Object> get props => [explores];
}

class UpdateFavorites extends ExploreEvent {
  final List<Explore> explores;

  const UpdateFavorites({required this.explores});

  @override
  List<Object> get props => [explores];
}

// class UpdateBookmarks extends ExploreEvent {
//   final List<Explore> explores;

//   const UpdateBookmarks({required this.explores});

//   @override
//   List<Object> get props => [explores];
// }
