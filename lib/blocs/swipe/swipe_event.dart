part of 'swipe_bloc.dart';

abstract class SwipeEvent extends Equatable {
  const SwipeEvent();

  @override
  List<Object?> get props => [];
}

class LoadGroups extends SwipeEvent {}

class UpdateHome extends SwipeEvent {
  final List<Group>? groups;

  const UpdateHome({
    required this.groups,
  });

  @override
  List<Object?> get props => [groups];
}

class SwipeLeft extends SwipeEvent {
  final Group group;

  const SwipeLeft({
    required this.group,
  });

  @override
  List<Object?> get props => [group];
}

class SwipeRight extends SwipeEvent {
  final Group group;

  const SwipeRight({
    required this.group,
  });

  @override
  List<Object?> get props => [group];
}
