import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:lynx/repositories/auth/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'signin_state.dart';

class SigninCubit extends Cubit<SigninState> {
  final AuthRepository _authRepository;

  SigninCubit({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(SigninState.initial());

  void numberChanged(String value) {
    emit(state.copyWith(number: value, status: SigninStatus.initial));
  }

  void verificationCodeChanged(String value) {
    emit(state.copyWith(verificationCode: value, status: SigninStatus.initial));
  }

  void sendCode() async {
    if (state.number.isEmpty || state.status == SigninStatus.sendingCode)
      return;
    emit(state.copyWith(status: SigninStatus.sendingCode));
    try {
      await _authRepository.sendCode(
        number: state.number,
      );
      emit(state.copyWith(status: SigninStatus.codeSent));
    } catch (_) {}
  }

  Future<void> signIn() async {
    if (state.verificationCode.isEmpty ||
        state.status == SigninStatus.verifyingCode) return;
    emit(state.copyWith(status: SigninStatus.verifyingCode));
    try {
      var user = await _authRepository.signInWithCode(
        verificationCode: state.verificationCode,
      );
      emit(state.copyWith(status: SigninStatus.success, user: user));
    } catch (error) {
      throw Exception(error);
    }
  }
}
