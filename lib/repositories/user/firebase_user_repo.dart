// import 'package:rxdart/rxdart.dart';
// import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lynx/log.dart';

import '/repositories/repositories.dart';
import '/models/models.dart';

class FirebaseUserRepo implements UserRepository {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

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

    if (phoneNumber.startsWith('+1')) {
      phoneNumber = phoneNumber.substring(2);
    }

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
    return await _firebaseFirestore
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
    return await _firebaseFirestore
        .collection('users')
        .doc(userId)
        .delete()
        .then(
          (value) => logger.i('User document deleted.'),
        );
  }
}
