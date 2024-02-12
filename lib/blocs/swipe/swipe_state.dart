part of 'swipe_bloc.dart';

abstract class SwipeState extends Equatable {
  const SwipeState();

  @override
  List<Object> get props => [];
}

class SwipeLoading extends SwipeState {}

class SwipeLoaded extends SwipeState {
  final List<Group> groups;

  const SwipeLoaded({
    required this.groups,
  });

  @override
  List<Object> get props => [groups];
}

class SwipeMatched extends SwipeState {
  final Group group;

  const SwipeMatched({
    required this.group,
  });

  @override
  List<Object> get props => [group];
}

class SwipeError extends SwipeState {}

class SwipeNoGroup extends SwipeState {}
