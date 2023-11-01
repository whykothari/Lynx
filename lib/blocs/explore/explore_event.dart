part of 'explore_bloc.dart';

abstract class ExploreEvent extends Equatable {
  const ExploreEvent();

  @override
  List<Object> get props => [];
}

class LoadExplores extends ExploreEvent {}

class UpdateExplores extends ExploreEvent {
  final List<Explore> explores;

  const UpdateExplores({required this.explores});

  @override
  List<Object> get props => [explores];
}
