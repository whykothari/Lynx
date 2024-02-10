import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lynx/log.dart';
import 'package:lynx/models/models.dart' as models;
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/repositories.dart';

class FirebaseNotificationRepo implements NotificationRepository {
  final GroupRepository _groupRepository = GroupRepository();
  final ChatRepository _chatRepository = ChatRepository();
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  FirebaseNotificationRepo(bool useCaching) {
    _firebaseFirestore.settings = Settings(persistenceEnabled: useCaching);
  }

  @override
  Future<void> createNotification(models.User user,
      models.NotificationType type, models.NotificationPayload payload) async {
    String notificationId =
        await _firebaseFirestore.collection('notifications').add({
      'user_id': user.id,
      'type': type.index,
      'payload': payload.toJson(),
      'isSeen': false,
      'createdAt': DateTime.now().toIso8601String(),
    }).then((value) => value.id);
    logger.i("New notification created with ID: $notificationId");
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
          (value) => logger.i('Notification marked seen.'),
        );
  }

  @override
  Future<void> acceptGroupInvite(String groupId, models.User user) async {
    try {
      Group group = await _groupRepository.getGroup(groupId).first;
      logger.i('Accepting group invitation from: $group');
      if (group.members.length == 4) {
        await _firebaseFirestore.collection('groups').doc(groupId).update({
          'isFull': true,
        });
      } else {
        await _firebaseFirestore.collection('groups').doc(groupId).update({
          'members': FieldValue.arrayUnion([user.userCard()])
        });
        await _firebaseFirestore
            .collection('users')
            .doc(user.id)
            .update({'groupId': groupId});

        // Update the chat document
        // FieldValue.arrayUnion does not support adding duplicates
        // TODO: Change data model from having two fields "memberIds" and "memberGroupIds"
        // perhaps to a map "members", where each entry has a memberId and memberGroupId
        Chat chat = await _chatRepository.getChat(group.chatId).first;
        chat.memberGroupIds.add(groupId);

        await _firebaseFirestore.collection('chats').doc(group.chatId).update({
          'memberIds': FieldValue.arrayUnion([user.id]),
          'memberGroupIds': chat.memberGroupIds,
        });

        // Update the chat document of all matches
        for (Map<String, dynamic> matchedGroup in group.matches!) {
          // TODO: same as above for chat
          Chat matchedChat =
              await _chatRepository.getChat(matchedGroup['chatId']).first;
          matchedChat.memberGroupIds.add(groupId);
          await _firebaseFirestore
              .collection('chats')
              .doc(matchedGroup['chatId'])
              .update({
            'memberIds': FieldValue.arrayUnion([user.id]),
            'memberGroupIds': matchedChat.memberGroupIds,
          });
        }
        logger.i('User added to group.');
      }
    } catch (exception) {
      loggerWS.e(exception);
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
          (value) => logger.i('Notification marked seen.'),
        );
  }
}
