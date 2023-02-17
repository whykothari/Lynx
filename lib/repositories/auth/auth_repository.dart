import 'package:firebase_auth/firebase_auth.dart';

import 'base_auth_repository.dart';

class AuthRepository extends BaseAuthRepository {
  final FirebaseAuth _firebaseAuth;
  String? _verificationId;

  AuthRepository({FirebaseAuth? firebaseAuth})
      : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  @override
  Future<User?> signInWithCredential(
      {required PhoneAuthCredential credential}) async {
    try {
      final userCredential =
          await _firebaseAuth.signInWithCredential(credential);
      final user = userCredential.user;
      return user;
    } catch (_) {}
  }

  @override
  Future<User?> signInWithCode({required String verificationCode}) async {
    try {
      final userCredential =
          await _firebaseAuth.signInWithCredential(PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: verificationCode,
      ));
      final user = userCredential.user;
      return user;
    } catch (_) {}
  }

  @override
  Future<void> sendCode({required String number}) async {
    try {
      await _firebaseAuth.verifyPhoneNumber(
          phoneNumber: '+1$number',
          codeSent: (verificationId, forceResendingToken) {
            _verificationId = verificationId;
          },
          verificationCompleted: (phoneAuthCredential) {
            signInWithCredential(credential: phoneAuthCredential);
          },
          verificationFailed: (error) {
            print(error.message);
          },
          codeAutoRetrievalTimeout: (verificationId) {
            _verificationId = verificationId;
          },
          timeout: const Duration(seconds: 120));
    } catch (_) {}
  }

  @override
  Stream<User?> get user {
    final user = _firebaseAuth.userChanges();
    print(user);
    return user;
  }

  @override
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}
