import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lynx/repositories/repositories.dart';

import './auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;
  final UserRepository _userRepository;
  bool _isUserRegistered = false;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  AuthCubit(
      {required AuthRepository authRepository,
      required UserRepository userRepository})
      : _authRepository = authRepository,
        _userRepository = userRepository,
        super(AuthInitialState());

  Future<void> checkIfUserRegistered() async {
    User? currentUser = _auth.currentUser;
    if (currentUser != null) {
      _isUserRegistered =
          await _userRepository.checkIfUserRegistered(currentUser.uid);
      if (_isUserRegistered) {
        print('User registered logging in');
        emit(AuthLoggedInState(currentUser));
      } else {
        print('User not registered yet');
        emit(AuthNewUserRegistrationState(currentUser));
      }
    } else {
      emit(AuthLoggedOutState());
    }
  }

  Future<void> sendCode(String phoneNumber) async {
    emit(AuthLoadingState());
    // User? currentUser = _auth.currentUser;
    // print("Current User: $currentUser");
    await _authRepository.sendCode(
        phoneNumber: phoneNumber,
        codeSentCallback: (message) {
          if (message == 'Success') {
            emit(AuthCodeSentState());
          } else {
            print(message);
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
    emit(AuthLoadingState());
    try {
      User? user = await _authRepository.verifyCode(verificationCode: code);
      if (user != null) {
        _isUserRegistered =
            await _userRepository.checkIfUserRegistered(user.uid);
        if (!_isUserRegistered) {
          emit(AuthNewUserRegistrationState(user));
        } else if (_isUserRegistered) {
          emit(AuthLoggedInState(user));
        }
      } else {
        throw FirebaseAuthException(code: "ERROR", message: "ERROR");
      }
    } on FirebaseAuthException catch (ex) {
      print(ex.message.toString());
      emit(AuthErrorState(ex.message.toString()));
    }
  }

  Future<void> signOut() async {
    if (state is AuthLoggedOutState) throw Exception('Already logged out');
    await _authRepository.signOut();
    emit(AuthLoggedOutState());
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

  void initialState() {
    emit(AuthInitialState());
  }
}
