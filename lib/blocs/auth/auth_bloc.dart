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

    _authUserSubscription = _authRepository.user.listen((authUser) {
      if (authUser != null) {
        print("Auth bloc authUser non null");
        _userRepository.getUser(authUser.uid).listen((user) {
          if (user.id != null && user.id!.isNotEmpty) {
            print("Auth bloc user non null");
            add(AuthUserChanged(authUser: authUser, user: user));
          } else {
            print("Auth bloc user null");
            add(AuthUserChanged(authUser: authUser));
          }
        });
      } else {
        add(AuthUserChanged(authUser: authUser));
      }
    });
  }

  void _onAuthUserChanged(
    AuthUserChanged event,
    Emitter<AuthState> emit,
  ) {
    print("Auth bloc user changed");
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
