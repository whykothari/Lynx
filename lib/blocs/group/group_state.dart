part of 'group_bloc.dart';

abstract class GroupState extends Equatable {
  const GroupState();

  @override
  List<Object> get props => [];
}

class GroupLoading extends GroupState {}

class GroupLoaded extends GroupState {
  final Group group;

  const GroupLoaded({required this.group});

  @override
  List<Object> get props => [group];
}

class NoActiveGroup extends GroupState {}
