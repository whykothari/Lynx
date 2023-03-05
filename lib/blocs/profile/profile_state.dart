part of 'profile_bloc.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final User user;
  final bool isEditing;
  final GoogleMapController? controller;

  const ProfileLoaded({
    required this.user,
    this.isEditing = false,
    this.controller,
  });

  @override
  List<Object?> get props => [user, isEditing, controller];
}
