import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

import '/models/models.dart';
import '/repositories/repositories.dart';
import 'user_repo_factory.dart';

class MockUserRepo implements UserRepository {
  final FakeFirebaseFirestore _firebaseFirestore = FakeFirebaseFirestore();

  @override
  Stream<User> getUser(String userId) {
    return _firebaseFirestore
        .collection('users')
        .doc(userId)
        .snapshots()
        .map((snap) => User.fromSnapshot(snap));
  }

  @override
  Future<void> createUser(User user) async {
    await _firebaseFirestore.collection('users').doc(user.id).set(user.toMap());
  }

  @override
  Future<bool> checkIfUserRegistered(String uid) async {
    print("User reg check ID: $uid");

    // Added here as workaround
    await setupMockDatabase();

    bool isRegistered = false;
    await _firebaseFirestore.collection('users').doc(uid).get().then((value) {
      if (value.exists) {
        isRegistered = true;
      }
    });
    return isRegistered;
  }

  @override
  Future<String?> getUserIdByPhoneNumber(String phoneNumber) async {
    String? userId;
    await _firebaseFirestore
        .collection('users')
        .where('phoneNumber', isEqualTo: phoneNumber)
        .get()
        .then((value) {
      if (value.docs.isNotEmpty) {
        userId = value.docs.first.id;
      }
    });
    return userId;
  }

  @override
  Future<User?> getUserByPhoneNumber(String phoneNumber) async {
    User? user;
    await _firebaseFirestore
        .collection('users')
        .where('phoneNumber', isEqualTo: "+1$phoneNumber")
        .get()
        .then((value) {
      if (value.docs.isNotEmpty) {
        user = User.fromSnapshot(value.docs.first);
      }
    });
    return user;
  }

  @override
  Future<void> updateUser(User user) async {
    return _firebaseFirestore
        .collection('users')
        .doc(user.id)
        .update(user.toMap())
        .then(
          (value) => print('User document updated.'),
        );
  }

  @override
  Future<void> updateUserPictures(User user, String imageName) async {
    String downloadUrl =
        await StorageRepository().getDownloadURL(user, imageName);

    return _firebaseFirestore.collection('users').doc(user.id).update({
      'imageUrls': FieldValue.arrayUnion([downloadUrl])
    });
  }

  Future<void> setupMockDatabase() async {
    await _firebaseFirestore
        .doc("users/${"QPym0607ClVekJn42rwbAktoJGF3"}")
        .set({
      "additionalPictures": [],
      "age": 0,
      "ageRangePreference": [],
      "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "3dmqnI0k9YTOUYqEOzrR",
      "hometown": "",
      "location": "Boston",
      "interests": [],
      "name": "Yash",
      "occupation": "Lynx CTO",
      "phoneNumber": "+15555550100",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore
        .doc("users/${"QPym0607ClVekJn42rwbAktoJGF3"}")
        .set({
      "additionalPictures": [],
      "age": 0,
      "ageRangePreference": [],
      "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "3dmqnI0k9YTOUYqEOzrR",
      "hometown": "",
      "location": "Boston",
      "interests": [],
      "name": "Yash",
      "occupation": "Lynx CTO",
      "phoneNumber": "+15555550100",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore
        .doc("users/${"QPym0607ClVekJn42rwbAktoJGF3"}")
        .set({
      "additionalPictures": [],
      "age": 0,
      "ageRangePreference": [],
      "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "3dmqnI0k9YTOUYqEOzrR",
      "hometown": "",
      "location": "Boston",
      "interests": [],
      "name": "Yash",
      "occupation": "Lynx CTO",
      "phoneNumber": "+15555550100",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    return;
  }
}
