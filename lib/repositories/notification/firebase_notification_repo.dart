import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lynx/models/models.dart';

import 'notifcation_repo_factory.dart';

class FirebaseNotificationRepo implements NotificationRepository {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  @override
  Future<void> createNotification(
      User user, NotificationType type, NotificationPayload payload) async {
    String notificationId =
        await _firebaseFirestore.collection('notifications').add({
      'userId': user.id,
      'type': type.toString(),
      'payload': payload.toJson(),
    }).then((value) => value.id);
    print("New notification created with ID: $notificationId");
  }

  @override
  Stream<List<Notification>> getNotifications(User user) {
    return _firebaseFirestore
        .collection('chats')
        .where('userId', isEqualTo: user.id)
        .where('isSeen', isNotEqualTo: true)
        .snapshots()
        .map((snap) {
      return snap.docs.map((doc) => Notification.fromJson(doc.data())).toList();
    });
  }

  @override
  Future<void> deleteNotifications(Notification notification) async {
    notification.isSeen = true;
    return _firebaseFirestore
        .collection('notifications')
        .doc(notification.id)
        .update(notification.toJson())
        .then(
          (value) => print('Notification marked seen.'),
        );
  }
}
