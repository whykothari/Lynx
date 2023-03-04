import 'package:firebase_auth/firebase_auth.dart';

class AuthRepository {
  final FirebaseAuth _firebaseAuth;
  String? _verificationId;

  AuthRepository({FirebaseAuth? firebaseAuth})
      : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  Future<User?> signInWithCredential(
      {required PhoneAuthCredential credential}) async {
    try {
      final userCredential =
          await _firebaseAuth.signInWithCredential(credential);
      final user = userCredential.user;
      return user;
    } catch (_) {}
    return null;
  }

  Future<User?> verifyCode({required String verificationCode}) async {
    try {
      final userCredential =
          await _firebaseAuth.signInWithCredential(PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: verificationCode,
      ));
      final user = userCredential.user;
      return user;
    } on FirebaseAuthException {
      rethrow;
    }
  }

  Future<void> sendCode({required String phoneNumber}) async {
    try {
      await _firebaseAuth.verifyPhoneNumber(
          phoneNumber: '+1$phoneNumber',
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

  Stream<User?> get user {
    return _firebaseAuth.userChanges();
  }

  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}
