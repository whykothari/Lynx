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

class ExploreUnavailable extends ExploreState {}

class ExploreError extends ExploreState {}
