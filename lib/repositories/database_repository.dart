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

  Future<User?> getUserByPhoneNumber(String phoneNumber) async {
    User? user;
    await _firebaseFirestore
        .collection('users')
        .where('phoneNumber', isEqualTo: phoneNumber)
        .get()
        .then((value) {
      if (value.docs.isNotEmpty) {
        user = User.fromSnapshot(value.docs.first);
      }
    });
    return user;
  }

  Future<void> updateUser(User user) async {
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

  Stream<Group> getGroup(String groupId) {
    return _firebaseFirestore
        .collection('groups')
        .doc(groupId)
        .snapshots()
        .map((snap) => Group.fromSnapshot(snap));
  }

  Future<Group?> getGroupFromUserId(String userId) async {
    Group? group;
    await _firebaseFirestore
        .collection('groups')
        .where('memberIds', arrayContains: userId)
        .get()
        .then((value) {
      if (value.docs.isNotEmpty) {
        return group = Group.fromSnapshot(value.docs.first);
      }
    });
    return group;
  }

  Future<String> createGroup(Group group) async {
    var addedGroup =
        await _firebaseFirestore.collection('groups').add(group.toMap());
    for (String userId in group.memberIds!) {
      await _firebaseFirestore.collection('users').doc(userId).update({
        'groupId': addedGroup.id
        //'groupIds': FieldValue.arrayUnion([addedGroup.id])
      });
    }
    return addedGroup.id;
    //TODO: Create chat for group
  }

  Future<void> updateGroup(Group group) async {
    return _firebaseFirestore
        .collection('groups')
        .doc(group.id)
        .update(group.toMap())
        .then(
          (value) => print('Group document updated.'),
        );
  }

  Future<void> addMemberToGroup(User user, String groupId) async {
    await _firebaseFirestore.collection('groups').doc(groupId).update({
      'memberIds': FieldValue.arrayUnion([user.id])
    });
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayUnion([groupId])
    });
  }

  Future<void> removeMemberFromGroup(User user, String groupId) async {
    await _firebaseFirestore.collection('groups').doc(groupId).update({
      'memberIds': FieldValue.arrayRemove([user.id])
    });
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayRemove([groupId])
    });
  }

  /* Future<void> deleteGroup(User user, String groupId) async {
    await _firebaseFirestore.collection('groups').doc(groupId).delete();
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayRemove([groupId])
    });
  }*/

  Future<void> deleteGroup(Group group) async {
    for (String userId in group.memberIds!) {
      await _firebaseFirestore.collection('users').doc(userId).update({
        // Null or empty string
        'groupId': null,
      });
    }
    await _firebaseFirestore.collection('groups').doc(group.id).delete();
  }
}
