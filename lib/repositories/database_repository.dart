// import 'package:rxdart/rxdart.dart';
// import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/repositories/repositories.dart';
import '/models/models.dart';

class DatabaseRepository {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  Stream<User> getUser(String userId) {
    return _firebaseFirestore
        .collection('users')
        .doc(userId)
        .snapshots()
        .map((snap) => User.fromSnapshot(snap));
  }

  Future<void> createUser(User user) async {
    await _firebaseFirestore.collection('users').doc(user.id).set(user.toMap());
  }

  // TODO: check if using ID from auth repo would be faster.
  Future<bool> checkIfUserRegistered(String phoneNumber) async {
    bool isRegistered = false;
    await _firebaseFirestore
        .collection('users')
        .where('phoneNumber', isEqualTo: phoneNumber)
        .get()
        .then((value) {
      if (value.docs.isNotEmpty) {
        isRegistered = true;
      }
    });
    return isRegistered;
  }

  Future<void> updateUser(User user) async {
    print(user.id);
    return _firebaseFirestore
        .collection('users')
        .doc(user.id)
        .update(user.toMap())
        .then(
          (value) => print('User document updated.'),
        );
  }

  Future<void> updateUserPictures(User user, String imageName) async {
    String downloadUrl =
        await StorageRepository().getDownloadURL(user, imageName);

    return _firebaseFirestore.collection('users').doc(user.id).update({
      'imageUrls': FieldValue.arrayUnion([downloadUrl])
    });
  }

  Future<void> createGroup(Group group) async {
    var addedGroup =
        await _firebaseFirestore.collection('group').add(group.toMap());
    for (String userId in group.memberIds!) {
      await _firebaseFirestore.collection('users').doc(userId).update({
        'groupIds': FieldValue.arrayUnion([addedGroup.id])
      });
    }
  }

  Future<void> updateGroup(Group group) async {
    return _firebaseFirestore
        .collection('group')
        .doc(group.id)
        .update(group.toMap())
        .then(
          (value) => print('Group document updated.'),
        );
  }

  Future<void> addMemberToGroup(User user, String groupId) async {
    await _firebaseFirestore.collection('group').doc(groupId).update({
      'memberIds': FieldValue.arrayUnion([user.id])
    });
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayUnion([groupId])
    });
  }

  Future<void> removeMemberFromGroup(User user, String groupId) async {
    await _firebaseFirestore.collection('group').doc(groupId).update({
      'memberIds': FieldValue.arrayRemove([user.id])
    });
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayRemove([groupId])
    });
  }

  Future<void> deleteGroup(User user, String groupId) async {
    await _firebaseFirestore.collection('group').doc(groupId).delete();
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayRemove([groupId])
    });
  }
}
