part of 'explore_page_bloc.dart';

abstract class ExplorePageState extends Equatable {
  const ExplorePageState();

  @override
  List<Object> get props => [];
}

class ExplorePageLoading extends ExplorePageState {}

class ExplorePageLoaded extends ExplorePageState {
  final Explore explore;
  const ExplorePageLoaded({required this.explore});

  @override
  List<Object> get props => [explore];
}

class ExplorePageUnavailable extends ExplorePageState {}

class ExplorePageError extends ExplorePageState {}
