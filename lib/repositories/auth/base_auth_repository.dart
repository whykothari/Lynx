import 'package:firebase_auth/firebase_auth.dart';

abstract class BaseAuthRepository {
  Stream<User?> get user;
  Future<void> sendCode({
    required String number,
  });
  Future<User?> signInWithCredential({
    required PhoneAuthCredential credential,
  });
  Future<User?> signInWithCode({
    required String verificationCode,
  });
  Future<void> signOut();
}
