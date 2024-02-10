import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart' as auth;
import '../../models/models.dart';
import '/repositories/repositories.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;
  final UserRepository _userRepository;
  StreamSubscription<auth.User?>? _authUserSubscription;

  AuthBloc({
    required AuthRepository authRepository,
    required UserRepository userRepository,
  })  : _authRepository = authRepository,
        _userRepository = userRepository,
        super(const AuthState.unknown()) {
    on<AuthUserChanged>(_onAuthUserChanged);
    on<LoadFirebaseUser>(_onLoadFirebaseUser);

    _authUserSubscription = _authRepository.user.listen((authUser) {
      if (authUser != null) {
        _userRepository.getUser(authUser.uid).listen((user) {
          if (user.id != null && user.id!.isNotEmpty) {
            add(AuthUserChanged(authUser: authUser, user: user));
          } else {
            add(AuthUserChanged(authUser: authUser));
          }
        });
      } else {
        add(AuthUserChanged(authUser: authUser));
      }
    });
  }

  void _onLoadFirebaseUser(
    LoadFirebaseUser event,
    Emitter<AuthState> emit,
  ) async {
    User user = await _userRepository.getUser(event.authUser.uid).first;
    emit(AuthState.authenticated(authUser: event.authUser, user: user));
  }

  void _onAuthUserChanged(
    AuthUserChanged event,
    Emitter<AuthState> emit,
  ) {
    event.authUser != null
        ? emit(AuthState.authenticated(
            authUser: event.authUser!,
            user: event.user,
          ))
        : emit(const AuthState.unauthenticated());
  }

  @override
  Future<void> close() {
    _authUserSubscription?.cancel();
    return super.close();
  }
}
