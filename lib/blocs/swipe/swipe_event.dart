part of 'swipe_bloc.dart';

abstract class SwipeEvent extends Equatable {
  const SwipeEvent();

  @override
  List<Object?> get props => [];
}

class LoadUsers extends SwipeEvent {}

class UpdateHome extends SwipeEvent {
  final List<Group>? groups;

  UpdateHome({
    required this.groups,
  });

  @override
  List<Object?> get props => [groups];
}

class SwipeLeft extends SwipeEvent {
  final Group group;

  SwipeLeft({
    required this.group,
  });

  @override
  List<Object?> get props => [group];
}

class SwipeRight extends SwipeEvent {
  final Group group;

  SwipeRight({
    required this.group,
  });

  @override
  List<Object?> get props => [group];
}
