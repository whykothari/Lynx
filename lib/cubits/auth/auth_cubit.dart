import 'package:lynx/repositories/repositories.dart';

import './auth_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;
  final DatabaseRepository _databaseRepository;
  bool _isUserRegistered = false;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  AuthCubit(
      {required AuthRepository authRepository,
      required DatabaseRepository databaseRepository})
      : _authRepository = authRepository,
        _databaseRepository = databaseRepository,
        super(AuthInitialState());

  /*Future<void> checkIfUserRegistered() async {

    User? currentUser = _auth.currentUser;
    if (currentUser == null) {
      emit(AuthLoggedOutState());
    } else {
      emit(AuthLoadingState());
    }
  }*/

  Future<void> checkIfUserRegistered() async {
    User? currentUser = _auth.currentUser;
    if (currentUser != null) {
      print("CHECKING PHONE: ${currentUser.phoneNumber!}");
      _isUserRegistered = await _databaseRepository
          .checkIfUserRegistered(currentUser.phoneNumber!);
      if (_isUserRegistered) {
        emit(AuthLoggedInState(currentUser));
      } else {
        print("PRE NEW USER REG");
        print(currentUser.uid);
        print(currentUser.phoneNumber);
        // Added currentUser here
        emit(AuthNewUserRegistrationState(currentUser));
      }
    } else {
      emit(AuthLoggedOutState());
    }
  }

  Future<void> sendCode(String phoneNumber) async {
    emit(AuthLoadingState());
    await _authRepository.sendCode(phoneNumber: phoneNumber);
    _isUserRegistered =
        await _databaseRepository.checkIfUserRegistered('+1$phoneNumber');
    print("User $phoneNumber Registered: $_isUserRegistered");
    emit(AuthCodeSentState());
  }

  Future<void> verifyCode(String code) async {
    emit(AuthLoadingState());
    try {
      User? user = await _authRepository.verifyCode(verificationCode: code);
      if (user != null) {
        emit(AuthNewUserRegistrationState(user));
      }
      if (_isUserRegistered) {
        emit(AuthLoggedInState(user!));
      }
    } on FirebaseAuthException catch (ex) {
      emit(AuthErrorState(ex.message.toString()));
    }
  }

  Future<void> signOut() async {
    if (state is AuthLoggedOutState) throw Exception('Already logged out');
    await _authRepository.signOut();
    emit(AuthLoggedOutState());
  }

  String? getPhoneNumber() {
    return _auth.currentUser!.phoneNumber;
  }

  void registerUser() {
    emit(AuthLoggedInState(_auth.currentUser!));
  }
}
