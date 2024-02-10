part of 'explore_bloc.dart';

abstract class ExploreState extends Equatable {
  const ExploreState();

  @override
  List<Object> get props => [];
}

class ExploreLoading extends ExploreState {}

class ExploreLoaded extends ExploreState {
  final List<Explore> explores;
  const ExploreLoaded({required this.explores});

  @override
  List<Object> get props => [explores];
}

class FavoritesLoaded extends ExploreState {
  final List<Explore> explores;
  const FavoritesLoaded({required this.explores});

  @override
  List<Object> get props => [];
}

// class BookmarksLoaded extends ExploreState {
//   final List<Explore> explores;
//   const BookmarksLoaded({required this.explores});

//   @override
//   List<Object> get props => [];
// }

class ExploreUnavailable extends ExploreState {}

class FavoritesUnavailable extends ExploreState {}

// class BookmarksUnavailable extends ExploreState {}

class ExploreError extends ExploreState {}
