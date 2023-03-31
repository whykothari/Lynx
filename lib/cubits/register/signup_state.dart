/*part of 'signup_cubit.dart';

enum SignupStatus { initial, submitting, success, error }

class SignupState extends Equatable {
  // TODO: maybe take away ? quantifiers from name, user!
  final String phoneNumber;
  final String? name;
  final lynx_user.User? user;
  final SignupStatus status;
  // TODO: add other user properties, perhaps just use a user object as part of the state

  const SignupState({
    required this.phoneNumber,
    this.name,
    this.user,
    required this.status,
  });

  factory SignupState.initial() {
    return SignupState(
        phoneNumber: '',
        name: '',
        user: lynx_user.User.empty,
        status: SignupStatus.initial);
  }

  SignupState copyWith({
    String? phoneNumber,
    String? name,
    lynx_user.User? user,
    SignupStatus? status,
  }) {
    return SignupState(
        phoneNumber: phoneNumber ?? this.phoneNumber,
        name: name ?? this.name,
        user: user ?? this.user,
        status: status ?? this.status);
  }

  // TODO: Better validity check
  bool get isValid => phoneNumber.isNotEmpty;

  @override
  List<Object> get props =>
      [phoneNumber, name ?? '', user ?? lynx_user.User.empty, status];

  @override
  bool get stringify => true;
}
*/