part of 'group_bloc.dart';

abstract class GroupEvent extends Equatable {
  const GroupEvent();

  @override
  List<Object> get props => [];
}

class StartCreateGroup extends GroupEvent {
  final Group group;

  const StartCreateGroup({
    this.group = Group.empty,
  });

  @override
  List<Object> get props => [group];
}

class ContinueCreateGroup extends GroupEvent {
  final Group group;

  const ContinueCreateGroup({
    required this.group,
  });

  @override
  List<Object> get props => [group];
}

class UpdateGroup extends GroupEvent {
  final Group group;

  const UpdateGroup({
    required this.group,
  });

  @override
  List<Object> get props => [group];
}
