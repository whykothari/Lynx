import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/auth_repository.dart';
import 'package:lynx/models/user.dart' as lynx_user;

part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final AuthRepository _authRepository;
  SignupCubit({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(SignupState.initial());

  void phoneNumberChanged(String value) {
    emit(state.copyWith(phoneNumber: value, status: SignupStatus.initial));
  }

  void nameChanged(String value) {
    print("NAME CHANGED: ${value}");
    emit(state.copyWith(name: value, status: SignupStatus.initial));
  }

  void birthdayChanged(String value) {
    print("BIRTHDAY CHANGED: ${value}");
    emit(state.copyWith(name: value, status: SignupStatus.initial));
  }

  // This is already being done by checkIfUserRegistered()
  void signupWithPhoneNumber() async {
    // TODO: Handle not valid
    if (!state.isValid) return;
    try {
      await _authRepository.sendCode(phoneNumber: state.phoneNumber);
      emit(state.copyWith(status: SignupStatus.success));
    } catch (_) {}
  }
}
