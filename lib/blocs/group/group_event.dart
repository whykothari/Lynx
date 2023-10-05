part of 'group_bloc.dart';

abstract class GroupEvent extends Equatable {
  const GroupEvent();

  @override
  List<Object> get props => [];
}

class LoadGroup extends GroupEvent {
  final String? groupId;
  const LoadGroup({required this.groupId});

  @override
  List<Object> get props => groupId != null ? [groupId!] : [];
}

class AddUserByPhone extends GroupEvent {
  final User inviter;
  final Group group;
  final String phoneNumber;
  final ScaffoldMessengerState scaffoldMessenger;

  const AddUserByPhone({
    required this.inviter,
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
