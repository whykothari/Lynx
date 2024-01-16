import '../../config/globals.dart' as globals;
import '/models/models.dart';
import 'firebase_user_repo.dart';
import 'mock_user_repo.dart';

abstract class UserRepository {
  factory UserRepository() {
    if (globals.useMockDb == true) {
      return MockUserRepo();
    } else {
      return FirebaseUserRepo();
    }
  }

  Stream<User> getUser(String userId);

  Future<void> createUser(User user);

  Future<bool> checkIfUserRegistered(String uid);

  Future<String?> getUserIdByPhoneNumber(String phoneNumber);

  Future<User?> getUserByPhoneNumber(String phoneNumber);

  Future<void> updateUser(User user);

  Future<void> updateUserPictures(User user, String imageName);

  Future<void> deleteUser(String userId);
}
