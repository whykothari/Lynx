part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthUserChanged extends AuthEvent {
  final auth.User? authUser;
  final User? user;

  const AuthUserChanged({
    required this.authUser,
    this.user,
  });

  @override
  List<Object?> get props => [authUser];
}

class LoadFirebaseUser extends AuthEvent {
  final auth.User authUser;

  const LoadFirebaseUser({
    required this.authUser,
  });

  @override
  List<Object?> get props => [authUser];
}
