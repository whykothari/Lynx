import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/log.dart';

import 'package:lynx/repositories/repositories.dart';

import './auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;
  final UserRepository _userRepository;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  AuthCubit(
      {required AuthRepository authRepository,
      required UserRepository userRepository})
      : _authRepository = authRepository,
        _userRepository = userRepository,
        super(AuthInitialState());

  Future<void> checkIfUserRegistered() async {
    bool isUserRegistered = false;
    User? currentUser = _auth.currentUser;
    if (currentUser != null) {
      isUserRegistered =
          await _userRepository.checkIfUserRegistered(currentUser.uid);
      if (isUserRegistered && state is! AuthLoggedInState) {
        logger.i('User registered logging in');
        emit(AuthLoggedInState(currentUser));
      } else if (!isUserRegistered && state is! AuthNewUserRegistrationState) {
        logger.i('User not registered yet');
        emit(AuthNewUserRegistrationState(currentUser));
      }
    } else if (state is! AuthInitialState) {
      emit(AuthInitialState());
    }
  }

  Future<void> sendCode(String phoneNumber) async {
    if (state is! AuthLoadingState) {
      emit(AuthLoadingState());
    }
    // User? currentUser = _auth.currentUser;
    // print("Current User: $currentUser");
    await _authRepository.sendCode(
        phoneNumber: phoneNumber,
        codeSentCallback: (message) {
          if (message == 'Success') {
            emit(AuthCodeSentState());
          } else {
            logger.i(message);
          }
        });
    // Removed because we only need to check when the code is getting verified
    //_isUserRegistered = currentUser != null
    //    ? await _databaseRepository.checkIfUserRegistered(currentUser.uid)
    //    : false;
    // print("User $phoneNumber Registered: $_isUserRegistered");
    // emit(AuthCodeSentState());
  }

  Future<void> verifyCode(String code) async {
    if (state is! AuthLoadingState) {
      emit(AuthLoadingState());
    }
    try {
      User? user = await _authRepository.verifyCode(verificationCode: code);
      if (user != null) {
        await checkIfUserRegistered();
        // if (!_isUserRegistered) {
        //   emit(AuthNewUserRegistrationState(user));
        // } else if (_isUserRegistered) {
        //   emit(AuthLoggedInState(user));
        // }
      } else {
        throw FirebaseAuthException(code: "ERROR", message: "ERROR");
      }
    } on FirebaseAuthException catch (ex) {
      loggerWS.e(ex.message.toString());
      emit(AuthErrorState(ex.message.toString()));
    }
  }

  Future<void> signOut() async {
    if (state is AuthInitialState) throw Exception('Already logged out');
    await _authRepository.signOut();
    emit(AuthInitialState());
  }

  Future<void> deleteAccount() async {
    if (state is AuthInitialState) throw Exception('Logged out');
    await _userRepository.deleteUser(_auth.currentUser!.uid);
    await _authRepository.deleteAccount();
    emit(AuthInitialState());
  }

  String? getPhoneNumber() {
    return _auth.currentUser?.phoneNumber;
  }

  String? getUserID() {
    return _auth.currentUser?.uid;
  }

  // void registerUser() {
  //   emit(AuthLoggedInState(_auth.currentUser!));
  // }

  void resetState() {
    if (state is AuthInitialState) return;
    emit(AuthInitialState());
  }
}
