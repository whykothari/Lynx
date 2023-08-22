import '../../config/globals.dart' as globals;
import 'mock_auth_repo.dart';
import 'firebase_auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepository {
  factory AuthRepository() {
    if (globals.useMockDb == true) {
      return MockAuthRepo();
    } else {
      return FirebaseAuthRepo();
    }
  }

  Future<User?> verifyCode({required String verificationCode});
  Future<void> sendCode({required String phoneNumber});
  Stream<User?> get user;
  Future<void> signOut();
}
