part of 'register_group_bloc.dart';

abstract class RegisterGroupEvent extends Equatable {
  const RegisterGroupEvent();

  @override
  List<Object> get props => [];
}

class StartGroupRegistration extends RegisterGroupEvent {
  final Group group;

  const StartGroupRegistration({
    this.group = Group.empty,
  });

  @override
  List<Object> get props => [group];
}

class ContinueGroupRegistration extends RegisterGroupEvent {
  final Group group;

  const ContinueGroupRegistration({
    required this.group,
  });

  @override
  List<Object> get props => [group];
}
/*
class AddToNewGroupByPhone extends RegisterGroupEvent {
  final Group group;
  final String phoneNumber;
  final ScaffoldMessengerState scaffoldMessenger;

  const AddToNewGroupByPhone({
    required this.group,
    required this.phoneNumber,
    required this.scaffoldMessenger,
  });

  @override
  List<Object> get props => [group];
}*/

// class UpdateNewGroup extends RegisterGroupEvent {
//   final Group group;

//   const UpdateNewGroup({
//     required this.group,
//   });

//   @override
//   List<Object> get props => [group];
// }

class CreateNewGroup extends RegisterGroupEvent {
  final Group group;
  const CreateNewGroup({
    required this.group,
  });

  @override
  List<Object> get props => [group];
}

// class CancelCreateGroup extends RegisterGroupEvent {
//   final Group group;
//   const DeleteGroup({
//     required this.group,
//   });

//   @override
//   List<Object> get props => [group];
// }
