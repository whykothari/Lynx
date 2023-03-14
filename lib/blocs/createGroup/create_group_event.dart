part of 'create_group_bloc.dart';

abstract class CreateGroupEvent extends Equatable {
  const CreateGroupEvent();

  @override
  List<Object> get props => [];
}

class StartCreateGroup extends CreateGroupEvent {
  final Group group;

  const StartCreateGroup({
    this.group = Group.empty,
  });

  @override
  List<Object> get props => [group];
}

class ContinueCreateGroup extends CreateGroupEvent {
  final Group group;

  const ContinueCreateGroup({
    required this.group,
  });

  @override
  List<Object> get props => [group];
}

class UpdateGroup extends CreateGroupEvent {
  final Group group;

  const UpdateGroup({
    required this.group,
  });

  @override
  List<Object> get props => [group];
}
