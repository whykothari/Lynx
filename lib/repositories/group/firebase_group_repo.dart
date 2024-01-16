// import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lynx/log.dart';
import 'package:lynx/models/models.dart' as lynx_models;

import 'group_repo_factory.dart';

class FirebaseGroupRepo implements GroupRepository {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  FirebaseGroupRepo(bool useCaching) {
    _firebaseFirestore.settings = Settings(persistenceEnabled: useCaching);
  }

  // Handling all groups
  @override
  Stream<String?> getGroupIdStream(String userId) {
    return _firebaseFirestore
        .collection('users')
        .doc(userId)
        .snapshots()
        .map((userDoc) {
      return userDoc.data()?['groupId'] as String?;
    });
  }

  @override
  Stream<lynx_models.Group> getGroup(String groupId) {
    return _firebaseFirestore
        .collection('groups')
        .doc(groupId)
        .snapshots()
        .map((snap) => lynx_models.Group.fromSnapshot(snap));
  }

  @override
  Stream<List<lynx_models.Group>> getGroups(lynx_models.Group group) {
    return _firebaseFirestore.collection('groups').snapshots().map((snaps) =>
        snaps.docs.map((doc) => lynx_models.Group.fromSnapshot(doc)).toList());
  }

  @override
  Future<List<String>> createGroup(lynx_models.Group group) async {
    // Create a document in the chat collection to store the messages.
    String chatId = await _firebaseFirestore.collection('chats').add({
      'memberGroupIds': ([group.id]).toList(),
      'memberIds': group.members.map((e) => e["id"]).toList(),
      'messages': [],
    }).then((value) => value.id);
    group = group.copyWith(chatId: chatId);
    // print(group);
    var addedGroup =
        await _firebaseFirestore.collection('groups').add(group.toMap());
    // print(addedGroup);
    for (Map<String, dynamic> user in group.members) {
      await _firebaseFirestore.collection('users').doc(user["id"]).update({
        'groupId': addedGroup.id
        //'groupIds': FieldValue.arrayUnion([addedGroup.id])
      });
    }
    return [addedGroup.id, chatId];
  }

  @override
  Future<void> updateGroup(lynx_models.Group group) async {
    return _firebaseFirestore
        .collection('groups')
        .doc(group.id)
        .update(group.toMap())
        .then(
          (value) => logger.i('Group document updated.'),
        );
  }

  @override
  Future<void> addMemberToGroup(lynx_models.User inviter,
      lynx_models.Group group, lynx_models.User invitedUser) async {
    lynx_models.NotificationPayload groupInviteNotificationPayload =
        lynx_models.GroupInviteNotificationPayload(
            groupId: group.id!,
            groupName: group.name,
            inviterId: inviter.id!,
            inviterName: inviter.name);
    await _firebaseFirestore
        .collection('notifications')
        .where('user_id', isEqualTo: invitedUser.id)
        .where('isSeen', isEqualTo: false)
        .where('payload', isEqualTo: groupInviteNotificationPayload.toJson())
        .get()
        .then((value) async {
      if (value.docs.isNotEmpty) {
        logger.i("Notification already sent");
        return lynx_models.Notification.fromSnapshot(value.docs.first);
      } else {
        String notificationId =
            await _firebaseFirestore.collection('notifications').add({
          'user_id': invitedUser.id,
          'type': lynx_models.NotificationType.groupInvite.index,
          'payload': groupInviteNotificationPayload.toJson(),
          'isSeen': false,
          'createdAt': DateTime.now().toIso8601String(),
        }).then((value) => value.id);
        logger.i("New notification created with ID: $notificationId");
      }
    });
  }

  // @override
  // Future<void> addMemberToGroup(User user, Group group, String chatId) async {
  //   await _firebaseFirestore.collection('groups').doc(group.id).update({
  //     'members': FieldValue.arrayUnion([user.userCard()])
  //   });
  //   await _firebaseFirestore.collection('users').doc(user.id).update({
  //     'groupIds': FieldValue.arrayUnion([group.id])
  //   });
  //   // Update the chat document
  //   await _firebaseFirestore.collection('chats').doc(chatId).update({
  //     'memberIds': FieldValue.arrayUnion([user.id])
  //   });
  //   // Update the chat document of all matched groups
  //   for (Map<String, dynamic> matchedGroup in group.matches!) {
  //     await _firebaseFirestore
  //         .collection('chats')
  //         .doc(matchedGroup['chatId'])
  //         .update({
  //       'memberIds': FieldValue.arrayUnion([user.id])
  //     });
  //   }
  // }

  @override
  Future<void> removeMemberFromGroup(
      lynx_models.User user, lynx_models.Group group, String chatId) async {
    await _firebaseFirestore.collection('groups').doc(group.id).update({
      'members': FieldValue.arrayRemove([user.userCard()])
    });
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayRemove([group.id])
    });
    // Update the chat document
    await _firebaseFirestore.collection('chats').doc(chatId).update({
      'memberIds': FieldValue.arrayRemove([user.id])
    });
    // Update the chat document of all matches
    for (Map<String, dynamic> matchedGroup in group.matches!) {
      await _firebaseFirestore
          .collection('chats')
          .doc(matchedGroup['chatId'])
          .update({
        'memberIds': FieldValue.arrayRemove([user.id])
      });
    }
  }

  @override
  Future<void> addPlaceToGroup(lynx_models.Group group, String place) async {
    getGroup(group.id!).listen((group) async {
      if (group.places!.length == 5) {
        logger.i("Cant add more than 5 places");
      } else {
        await _firebaseFirestore.collection('groups').doc(group.id).update({
          'places': FieldValue.arrayUnion([place])
        });
      }
    });
  }

  @override
  Future<void> removePlaceFromGroup(
      lynx_models.Group group, String place) async {
    getGroup(group.id!).listen((group) async {
      if (group.places!.isEmpty) {
        logger.i("No places to remove");
      } else {
        await _firebaseFirestore.collection('groups').doc(group.id).update({
          'places': FieldValue.arrayRemove([place])
        });
      }
    });
  }

  /* Future<void> deleteGroup(User user, String groupId) async {
    await _firebaseFirestore.collection('groups').doc(groupId).delete();
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayRemove([groupId])
    });
  }*/

  @override
  Future<void> deleteGroup(lynx_models.Group group) async {
    for (Map<String, dynamic> user in group.members) {
      await _firebaseFirestore.collection('users').doc(user["id"]).update({
        'groupId': null,
      });
    }
    // Delete the chat document
    await _firebaseFirestore.collection('chats').doc(group.chatId).delete();
    // Update the chat document of all matched groups
    for (Map<String, dynamic> matchedGroup in group.matches!) {
      await _firebaseFirestore
          .collection('chats')
          .doc(matchedGroup['chatId'])
          .delete();
    }
    // Delete the group document
    await _firebaseFirestore.collection('groups').doc(group.id).delete();
  }
}
