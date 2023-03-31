/*import 'package:bloc/bloc.dart';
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
    emit(state.copyWith(name: value, status: SignupStatus.initial));
  }

  void birthdayChanged(String value) {
    emit(state.copyWith(name: value, status: SignupStatus.initial));
  }
}
*/