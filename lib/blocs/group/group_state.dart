part of 'group_bloc.dart';

abstract class GroupState extends Equatable {
  const GroupState();

  @override
  List<Object> get props => [];
}

class CreateGroupLoading extends GroupState {}

class CreateGroupLoaded extends GroupState {
  final Group group;

  const CreateGroupLoaded({required this.group});

  @override
  List<Object> get props => [group];
}

class HasActiveGroup extends GroupState {
  final Group group;

  const HasActiveGroup({required this.group});

  @override
  List<Object> get props => [group];
}
