import 'package:lynx/log.dart';
import 'package:lynx/repositories/auth/auth_repo_factory.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';

class MockAuthRepo implements AuthRepository {
  final MockFirebaseAuth _firebaseAuth;
  String? _verificationId;

  MockAuthRepo({MockFirebaseAuth? firebaseAuth})
      : _firebaseAuth = MockFirebaseAuth(
            mockUser: MockUser(uid: "user1", phoneNumber: "+15555550100")) {
    logger.i('Instantiating Mock auth DB');
  }

  @override
  Future<User?> verifyCode({required String verificationCode}) async {
    // Return auth user after checking code in fake DB
    logger.i("Mock DB verifying code...");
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
  Future<void> sendCode(
      {required String phoneNumber, required Function codeSentCallback}) async {
    // Check if phone number is valid
    logger.i("Mock DB sending code...");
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
  Stream<User?> get user {
    // Return auth user stream from fake DB
    logger.i("Mock DB getting user...");
    return _firebaseAuth.userChanges();
  }

  @override
  Future<void> deleteAccount() async {
    // Delete account from fake DB
    logger.i("Mock DB deleting account...");
    await _firebaseAuth.currentUser!.delete();
  }

  // Signing out works on the auth side,
  // but something buggy with the way
  // screens are being popped/pushed
  @override
  Future<void> signOut() async {
    // Sign out
    logger.i("Mock DB Signing out...");
    await _firebaseAuth.signOut();
  }
}
