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

class AddUserByPhone extends GroupEvent {
  Group group;
  final String phoneNumber;
  final ScaffoldMessengerState scaffoldMessenger;

  AddUserByPhone({
    required this.group,
    required this.phoneNumber,
    required this.scaffoldMessenger,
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

class CreateGroup extends GroupEvent {
  final Group group;
  const CreateGroup({
    required this.group,
  });

  @override
  List<Object> get props => [group];
}

class DeleteGroup extends GroupEvent {
  final Group group;
  const DeleteGroup({
    required this.group,
  });

  @override
  List<Object> get props => [group];
}

class SignOutGroup extends GroupEvent {
  const SignOutGroup();

  @override
  List<Object> get props => [];
}

class LoadGroup extends GroupEvent {
  final User user;
  const LoadGroup({
    required this.user,
  });

  @override
  List<Object> get props => [user];
}
