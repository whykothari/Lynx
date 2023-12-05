import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lynx/models/models.dart' as models;
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/repositories.dart';

class FirebaseNotificationRepo implements NotificationRepository {
  final GroupRepository _groupRepository = GroupRepository();
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  @override
  Future<void> createNotification(models.User user,
      models.NotificationType type, models.NotificationPayload payload) async {
    String notificationId =
        await _firebaseFirestore.collection('notifications').add({
      'user_id': user.id,
      'type': type.toString(),
      'payload': payload.toJson(),
    }).then((value) => value.id);
    print("New notification created with ID: $notificationId");
  }

  @override
  Stream<List<models.Notification>> getNotifications(models.User user) {
    return _firebaseFirestore
        .collection('notifications')
        .where('user_id', isEqualTo: user.id)
        .where('isSeen', isEqualTo: false)
        .snapshots()
        .map((snap) {
      return snap.docs
          .map((doc) => models.Notification.fromSnapshot(doc))
          .toList();
    });
  }

  @override
  Future<void> deleteNotifications(models.Notification notification) async {
    notification = notification.copyWith(isSeen: true);
    return _firebaseFirestore
        .collection('notifications')
        .doc(notification.id)
        .update(notification.toMap())
        .then(
          (value) => print('Notification marked seen.'),
        );
  }

  @override
  Future<void> acceptGroupInvite(String groupId, models.User user) async {
    try {
      Group group = await _groupRepository.getGroup(groupId).first;
      if (group.members!.length == 4) {
        await _firebaseFirestore.collection('groups').doc(groupId).update({
          'isFull': true,
        });
      } else {
        await _firebaseFirestore.collection('groups').doc(groupId).update({
          'members': FieldValue.arrayUnion([user.userCard()])
        });
        await _firebaseFirestore.collection('users').doc(user.id).update({
          'groupIds': FieldValue.arrayRemove([groupId])
        });
        // Update the chat document
        await _firebaseFirestore.collection('chats').doc(group.chatId).update({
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
        print('User added to group.');
      }
    } catch (exception) {
      print(exception);
      return null;
    }
  }

  @override
  Future<void> rejectGroupInvite(models.Notification notification) async {
    notification = notification.copyWith(isSeen: true);
    return _firebaseFirestore
        .collection('notifications')
        .doc(notification.id)
        .update(notification.toMap())
        .then(
          (value) => print('Notification marked seen.'),
        );
  }
}
