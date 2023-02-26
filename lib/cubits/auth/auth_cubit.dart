import 'package:lynx/repositories/repositories.dart';

import './auth_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;
  final DatabaseRepository _databaseRepository;
  bool _isUserRegistered = false;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  // String? _verificationId;

  AuthCubit(
      {required AuthRepository authRepository,
      required DatabaseRepository databaseRepository})
      : _authRepository = authRepository,
        _databaseRepository = databaseRepository,
        super(AuthInitialState()) {
    User? currentUser = _auth.currentUser;
    if (currentUser != null) {
      emit(AuthNewUserRegistrationState());
    } else if (_isUserRegistered) {
      emit(AuthLoggedInState(currentUser!));
    } else {
      emit(AuthLoggedOutState());
    }
  }

  Future<void> sendCode(String phoneNumber) async {
    emit(AuthLoadingState());
    await _authRepository.sendCode(phoneNumber: phoneNumber);
    _isUserRegistered =
        await _databaseRepository.checkIfUserRegistered(phoneNumber);
    emit(AuthCodeSentState());
    // await _auth.verifyPhoneNumber(
    //   phoneNumber: phoneNumber,
    //   codeSent: (verificationId, forceResendingToken) {
    //     _verificationId = verificationId;
    //     emit(AuthCodeSentState());
    //   },
    //   verificationCompleted: (phoneAuthCredential) {
    //     signInWithPhone(phoneAuthCredential);
    //   },
    //   verificationFailed: (error) {
    //     emit(AuthErrorState(error.message.toString()));
    //   },
    //   codeAutoRetrievalTimeout: (verificationId) {
    //     _verificationId = verificationId;
    //   },
    // );
  }

  Future<void> verifyCode(String code) async {
    emit(AuthLoadingState());
    try {
      User? user = await _authRepository.verifyCode(verificationCode: code);
      if (user != null) {
        emit(AuthNewUserRegistrationState());
      }
      if (_isUserRegistered) {
        emit(AuthLoggedInState(user!));
      }
    } on FirebaseAuthException catch (ex) {
      emit(AuthErrorState(ex.message.toString()));
    }
    //   UserCredential credential =
    // _authRepository.verifyCode(verificationCode: code);
    // PhoneAuthCredential credential = PhoneAuthProvider.credential(
    //     verificationId: _verificationId!, smsCode: code);
    // signInWithPhone(credential);
  }

  // void signInWithPhone(PhoneAuthCredential credential) async {
  //   try {
  //     UserCredential userCredential =
  //         await _auth.signInWithCredential(credential);
  //     if (userCredential.user != null) {
  //       emit(AuthLoggedInState(userCredential.user!));
  //     }
  //   } on FirebaseAuthException catch (ex) {
  //     emit(AuthErrorState(ex.message.toString()));
  //   }
  // }

  Future<void> signOut() async {
    if (state is AuthLoggedOutState) throw Exception('Already logged out');
    await _authRepository.signOut();
    emit(AuthLoggedOutState());
  }
}
