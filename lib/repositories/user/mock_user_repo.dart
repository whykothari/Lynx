import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:lynx/log.dart';

import '/models/models.dart';
import '/repositories/repositories.dart';

class MockUserRepo implements UserRepository {
  final FakeFirebaseFirestore _firebaseFirestore = FakeFirebaseFirestore();

  // Constructor
  MockUserRepo() : super() {
    setupMockDatabase();
  }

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
    logger.i("User reg check ID: $uid");

    // Added here as workaround
    // await setupMockDatabase();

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
          (value) => logger.i('User document updated.'),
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

  @override
  Future<void> deleteUser(String userId) async {
    return _firebaseFirestore
        .collection('users')
        .doc(userId)
        .delete()
        .then((value) => logger.i('User deleted.'));
  }

  Future<void> setupMockDatabase() async {
    await _firebaseFirestore.doc("users/${"user1"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group1",
      "hometown": "",
      "location": "City1",
      "interests": [],
      "name": "Name1",
      "occupation": "Job1",
      "phoneNumber": "+15555550100",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user2"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group1",
      "hometown": "",
      "location": "City1",
      "interests": [],
      "name": "Name2",
      "occupation": "Job2",
      "phoneNumber": "+11234567890",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user3"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group2",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name3",
      "occupation": "Job3",
      "phoneNumber": "+12345678901",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user4"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group2",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name4",
      "occupation": "Job4",
      "phoneNumber": "+13456789012",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user5"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group2",
      "hometown": "",
      "location": "City1",
      "interests": [],
      "name": "Name5",
      "occupation": "Job5",
      "phoneNumber": "+14567890123",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user6"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group3",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name6",
      "occupation": "Job6",
      "phoneNumber": "+15678901234",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user7"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group3",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name7",
      "occupation": "Job7",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user8"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group4",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name8",
      "occupation": "Job8",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user9"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group4",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name9",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user10"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group5",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name10",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user11"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group5",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name11",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user12"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group6",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name12",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user13"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group6",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name13",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user14"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group7",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name14",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user15"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group7",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name15",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user16"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group8",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name16",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user17"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group8",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name17",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user18"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group8",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name18",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user19"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "group8",
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name19",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user20"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": null,
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name20",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user21"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": null,
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name21",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    await _firebaseFirestore.doc("users/${"user22"}").set({
      "additionalPictures": [],
      "age": 25,
      "ageRangePreference": [],
      // "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": null,
      "hometown": "",
      "location": "City2",
      "interests": [],
      "name": "Name22",
      "occupation": "Job5",
      "phoneNumber": "+16789012345",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });
    return;
  }
}
