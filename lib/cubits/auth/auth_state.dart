import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthState {}

class AuthInitialState extends AuthState {}

class AuthLoadingState extends AuthState {}

class AuthCodeSentState extends AuthState {}

class AuthCodeVerifiedState extends AuthState {}

class AuthNewUserRegistrationState extends AuthState {
  final User user;
  AuthNewUserRegistrationState(this.user);

  @override
  String toString() {
    // TODO: implement toString
    return "User {phone: ${user.phoneNumber}, uid: ${user.uid}";
  }
}

class AuthLoggedInState extends AuthState {
  final User user;
  AuthLoggedInState(this.user);
}

class AuthLoggedOutState extends AuthState {}

class AuthErrorState extends AuthState {
  final String error;
  AuthErrorState(this.error);
}
