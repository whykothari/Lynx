part of 'signin_cubit.dart';

enum SigninStatus {
  initial,
  sendingCode,
  codeSent,
  verifyingCode,
  success,
  error
}

class SigninState extends Equatable {
  final String number;
  final String verificationCode;
  final SigninStatus status;
  final User? user;

  const SigninState({
    required this.number,
    required this.verificationCode,
    required this.status,
    this.user,
  });

  factory SigninState.initial() {
    return SigninState(
      number: '',
      verificationCode: '',
      status: SigninStatus.initial,
      user: null,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [number, verificationCode, status, user];

  SigninState copyWith({
    String? number,
    String? verificationCode,
    SigninStatus? status,
    User? user,
  }) {
    return SigninState(
      number: number ?? this.number,
      verificationCode: verificationCode ?? this.verificationCode,
      status: status ?? this.status,
      user: user ?? this.user,
    );
  }
}
