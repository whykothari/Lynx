part of 'register_group_bloc.dart';

abstract class RegisterGroupState extends Equatable {
  const RegisterGroupState();

  @override
  List<Object> get props => [];
}

class RegisterGroupLoading extends RegisterGroupState {}

class RegisterGroupLoaded extends RegisterGroupState {
  final Group group;

  const RegisterGroupLoaded({required this.group});

  @override
  List<Object> get props => [group];
}

class GroupRegistered extends RegisterGroupState {
  final Group group;

  const GroupRegistered({required this.group});

  @override
  List<Object> get props => [group];
}
