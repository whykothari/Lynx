part of 'register_bloc.dart';

abstract class RegisterEvent extends Equatable {
  const RegisterEvent();

  @override
  List<Object?> get props => [];
}

class StartRegisteration extends RegisterEvent {
  final User user;

  const StartRegisteration({
    this.user = User.empty,
  });

  @override
  List<Object?> get props => [user];
}

class ContinueRegistration extends RegisterEvent {
  final User user;

  const ContinueRegistration({
    required this.user,
  });

  @override
  List<Object?> get props => [user];
}

class UpdateUser extends RegisterEvent {
  final User user;

  const UpdateUser({
    required this.user,
  });

  @override
  List<Object> get props => [user];
}

class CreateUser extends RegisterEvent {
  final User user;
  const CreateUser({
    required this.user,
  });

  @override
  List<Object> get props => [user];
}

class UpdateUserImages extends RegisterEvent {
  final User? user;
  final XFile image;

  const UpdateUserImages({
    this.user,
    required this.image,
  });

  @override
  List<Object?> get props => [user, image];
}
