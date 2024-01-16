import 'package:firebase_auth/firebase_auth.dart';
import 'package:lynx/log.dart';
import 'package:lynx/repositories/auth/auth_repo_factory.dart';

class FirebaseAuthRepo implements AuthRepository {
  final FirebaseAuth _firebaseAuth;
  String? _verificationId;

  FirebaseAuthRepo({FirebaseAuth? firebaseAuth})
      : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  // Unused function?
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

  @override
  Future<void> sendCode(
      {required String phoneNumber, required Function codeSentCallback}) async {
    try {
      await _firebaseAuth.verifyPhoneNumber(
          phoneNumber: '+1$phoneNumber',
          codeSent: (verificationId, forceResendingToken) {
            _verificationId = verificationId;
            codeSentCallback('Success');
          },
          verificationCompleted:
              (PhoneAuthCredential phoneAuthCredential) async {
            await _firebaseAuth.signInWithCredential(phoneAuthCredential);
          },
          verificationFailed: (FirebaseAuthException e) {
            if (e.code == 'invalid-phone-number') {
              logger.i('The provided phone number is not valid.');
            } else {
              loggerWS.e(e.message);
            }
            // Handle other errors
          },
          codeAutoRetrievalTimeout: (verificationId) {
            _verificationId = verificationId;
          },
          timeout: const Duration(seconds: 120));
    } catch (_) {
      codeSentCallback('Failure');
    }
  }

  @override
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

  @override
  Stream<User?> get user {
    return _firebaseAuth.userChanges();
  }

  @override
  Future<void> deleteAccount() async {
    await _firebaseAuth.currentUser!.delete();
  }

  @override
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}
