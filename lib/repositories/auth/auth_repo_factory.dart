import 'package:firebase_auth/firebase_auth.dart';

import '../../config/globals.dart' as globals;
import 'firebase_auth_repo.dart';
import 'mock_auth_repo.dart';

abstract class AuthRepository {
  factory AuthRepository() {
    if (globals.useMockDb == true) {
      return MockAuthRepo();
    } else {
      return FirebaseAuthRepo();
    }
  }

  Future<User?> verifyCode({required String verificationCode});

  Future<void> sendCode(
      {required String phoneNumber, required Function codeSentCallback});

  Stream<User?> get user;

  Future<void> deleteAccount();

  Future<void> signOut();
}
