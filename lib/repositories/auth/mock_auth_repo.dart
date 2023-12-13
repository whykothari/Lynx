import 'package:lynx/repositories/auth/auth_repo_factory.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';

class MockAuthRepo implements AuthRepository {
  final MockFirebaseAuth _firebaseAuth;
  String? _verificationId;

  MockAuthRepo({MockFirebaseAuth? firebaseAuth})
      : _firebaseAuth = MockFirebaseAuth(
            mockUser: MockUser(uid: "user1", phoneNumber: "+15555550100")) {
    print('Instantiating Mock auth DB');
  }

  @override
  Future<User?> verifyCode({required String verificationCode}) async {
    // Return auth user after checking code in fake DB
    print("Mock DB verifying code...");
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
    print("Mock DB sending code...");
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
              print('The provided phone number is not valid.');
            } else {
              print(e.message);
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
    print("Mock DB getting user...");
    return _firebaseAuth.userChanges();
  }

  // Signing out works on the auth side,
  // but something buggy with the way
  // screens are being popped/pushed
  @override
  Future<void> signOut() async {
    // Sign out
    print("Mock DB Signing out...");
    await _firebaseAuth.signOut();
  }
}
