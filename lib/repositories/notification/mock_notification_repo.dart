import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:lynx/log.dart';
import 'package:lynx/repositories/repositories.dart';

import '/models/models.dart' as models;

class MockNotificationRepo implements NotificationRepository {
  final GroupRepository _groupRepository = GroupRepository();
  final FakeFirebaseFirestore _firebaseFirestore = FakeFirebaseFirestore();

  // Add a constructor here
  MockNotificationRepo() : super() {
    setupMockDatabase();
  }

  @override
  Future<void> createNotification(models.User user,
      models.NotificationType type, models.NotificationPayload payload) async {
    // check if notification from the user in the payload already exists
    // if it does, update the notification
    // else create a new notification
    await _firebaseFirestore
        .collection('notifications')
        .where('user_id', isEqualTo: user.id)
        .where('isSeen', isEqualTo: false)
        .where('payload', isEqualTo: payload.toJson())
        .get()
        .then((value) async {
      if (value.docs.isNotEmpty) {
        return models.Notification.fromSnapshot(value.docs.first);
      } else {
        String notificationId =
            await _firebaseFirestore.collection('notifications').add({
          'user_id': user.id,
          'type': type.toString(),
          'payload': payload.toJson(),
        }).then((value) => value.id);
        logger.i("New notification created with ID: $notificationId");
      }
    });
  }

  @override
  Stream<List<models.Notification>> getNotifications(models.User user) {
    return _firebaseFirestore
        .collection('notifications')
        .where('user_id', isEqualTo: user.id)
        .where('isSeen', isEqualTo: false)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => models.Notification.fromSnapshot(doc))
            .toList());
  }

  @override
  Future<void> deleteNotifications(models.Notification notification) async {
    notification = notification.copyWith(isSeen: true);
    return _firebaseFirestore
        .collection('notifications')
        .doc(notification.id)
        .update(notification.toMap())
        .then(
          (value) => logger.i('Notification marked seen.'),
        );
  }

  @override
  Future<void> acceptGroupInvite(String groupId, models.User user) async {
    _groupRepository.getGroup(groupId).listen((group) async {
      if (group.members.length == 5) {
        await _firebaseFirestore.collection('groups').doc(groupId).update({
          'isFull': true,
        });
      } else {
        await _firebaseFirestore.collection('groups').doc(groupId).update({
          'members': FieldValue.arrayUnion([user.userCard()])
        });
        // await _firebaseFirestore.collection('users').doc(user.id).update({
        //   'groupIds': FieldValue.arrayRemove([groupId])
        // });
        // Update the chat document
        await _firebaseFirestore.collection('chats').doc(group.chatId).update({
          'memberIds': FieldValue.arrayUnion([user.id])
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
    });
  }

  @override
  Future<void> rejectGroupInvite(models.Notification notification) async {
    notification = notification.copyWith(isSeen: true);
    return _firebaseFirestore
        .collection('notifications')
        .doc(notification.id)
        .update(notification.toMap())
        .then(
          (value) => logger.i('Notification marked seen.'),
        );
  }

  Future<void> setupMockDatabase() async {
    await _firebaseFirestore.doc("notifications/${"notification1"}").set({
      'user_id': "user1",
      'type': 0,
      'payload': {
        "group_id": "group2",
        "group_name": "group2",
        "inviter_id": "user3",
        "inviter_name": "user3",
      },
      'isSeen': true,
      'createdAt': "2023-10-03T02:07:57.736587",
    });
    await _firebaseFirestore.doc("notifications/${"notification2"}").set({
      'user_id': "user1",
      'type': 0,
      'payload': {
        "group_id": "group2",
        "group_name": "group2",
        "inviter_id": "user3",
        "inviter_name": "user3",
      },
      'isSeen': false,
      'createdAt': "2023-10-03T02:07:57.736587",
    });
    await _firebaseFirestore.doc("notifications/${"notification3"}").set({
      'user_id': "user1",
      'type': 0,
      'payload': {
        "group_id": "group3",
        "group_name": "group3",
        "inviter_id": "user6",
        "inviter_name": "user6",
      },
      'isSeen': false,
      'createdAt': "2023-10-03T02:07:57.736587",
    });
    await _firebaseFirestore.doc("notifications/${"notification4"}").set({
      'user_id': "user1",
      'type': 0,
      'payload': {
        "group_id": "group4",
        "group_name": "group4",
        "inviter_id": "user8",
        "inviter_name": "user8",
      },
      'isSeen': false,
      'createdAt': "2023-10-03T02:07:57.736587",
    });
    await _firebaseFirestore.doc("notifications/${"notification5"}").set({
      'user_id': "user1",
      'type': 0,
      'payload': {
        "group_id": "group5",
        "group_name": "group5",
        "inviter_id": "user10",
        "inviter_name": "user10",
      },
      'isSeen': false,
      'createdAt': "2023-10-03T02:07:57.736587",
    });
    await _firebaseFirestore.doc("notifications/${"notification6"}").set({
      'user_id': "user1",
      'type': 0,
      'payload': {
        "group_id": "group6",
        "group_name": "group6",
        "inviter_id": "user12",
        "inviter_name": "user12",
      },
      'isSeen': false,
      'createdAt': "2023-10-03T02:07:57.736587",
    });
    await _firebaseFirestore.doc("notifications/${"notification7"}").set({
      'user_id': "user1",
      'type': 0,
      'payload': {
        "group_id": "group7",
        "group_name": "group7",
        "inviter_id": "user14",
        "inviter_name": "user14",
      },
      'isSeen': false,
      'createdAt': "2023-10-03T02:07:57.736587",
    });
    await _firebaseFirestore.doc("notifications/${"notification8"}").set({
      'user_id': "user1",
      'type': 0,
      'payload': {
        "group_id": "group8",
        "group_name": "group8",
        "inviter_id": "user18",
        "inviter_name": "user18",
      },
      'isSeen': false,
      'createdAt': "2023-10-03T02:07:57.736587",
    });
    // _firebaseFirestore.doc("notifications/").get().then((value) {
    //   print(value.data());
    // });
    return;
  }
}
