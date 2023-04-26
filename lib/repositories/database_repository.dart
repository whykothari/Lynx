// import 'package:rxdart/rxdart.dart';
// import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;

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
  /*Future<bool> checkIfUserRegistered(String phoneNumber) async {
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
  }*/

  Future<bool> checkIfUserRegistered(String uid) async {
    print("User reg check ID: ${uid}");
    bool isRegistered = false;
    await _firebaseFirestore.collection('users').doc(uid).get().then((value) {
      if (value.exists) {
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

  //Handling all chats
  Stream<Chat> getChat(String chatId) {
    return _firebaseFirestore
        .collection('chats')
        .doc(chatId)
        .snapshots()
        .map((doc) {
      return Chat.fromJson(
        doc.data() as Map<String, dynamic>,
        id: doc.id,
      );
    });
  }

  Stream<List<Chat>> getChats(String groupId) {
    return _firebaseFirestore
        .collection('chats')
        .where('groupId', arrayContains: groupId)
        .snapshots()
        .map((snap) {
      return snap.docs
          .map((doc) => Chat.fromJson(doc.data(), id: doc.id))
          .toList();
    });
  }

  Future<void> addMessage(String chatId, chat_ui_types.Message message) {
    return _firebaseFirestore.collection('chats').doc(chatId).update({
      'messages': FieldValue.arrayUnion(
        [message.toJson()],
      )
    });
  }

  // Handling all chats
  Future<List<String>> createGroup(Group group) async {
    // Create a document in the chat collection to store the messages.
    String chatId = await _firebaseFirestore.collection('chats').add({
      'memberIds': group.memberIds,
      'messages': [],
    }).then((value) => value.id);
    group = group.copyWith(chatId: chatId);

    var addedGroup =
        await _firebaseFirestore.collection('groups').add(group.toMap());
    for (String userId in group.memberIds!) {
      await _firebaseFirestore.collection('users').doc(userId).update({
        'groupId': addedGroup.id
        //'groupIds': FieldValue.arrayUnion([addedGroup.id])
      });
    }
    return [addedGroup.id, chatId];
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

  Future<void> addMemberToGroup(
      User user, String groupId, String chatId) async {
    await _firebaseFirestore.collection('groups').doc(groupId).update({
      'memberIds': FieldValue.arrayUnion([user.id])
    });
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayUnion([groupId])
    });

    // Update the chat document
    await _firebaseFirestore.collection('chats').doc(chatId).update({
      'memberId': FieldValue.arrayRemove([user.id])
    });
  }

  Future<void> removeMemberFromGroup(
      User user, String groupId, String chatId) async {
    await _firebaseFirestore.collection('groups').doc(groupId).update({
      'memberIds': FieldValue.arrayRemove([user.id])
    });
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayRemove([groupId])
    });

    // Update the chat document
    await _firebaseFirestore.collection('chats').doc(chatId).update({
      'groupId': FieldValue.arrayRemove([user.id])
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
    print(group.id);
    print(group.chatId);
    // Delete the chat document
    await _firebaseFirestore.collection('chats').doc(group.chatId).delete();
    // Delete the group document
    await _firebaseFirestore.collection('groups').doc(group.id).delete();
  }
}
