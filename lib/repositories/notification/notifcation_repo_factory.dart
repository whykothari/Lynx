import '../../config/globals.dart' as globals;
import '/models/models.dart';
import 'firebase_notification_repo.dart';
import 'mock_notification_repo.dart';

abstract class NotificationRepository {
  factory NotificationRepository() {
    if (globals.useMockDb == true) {
      return MockNotificationRepo();
    } else {
      return FirebaseNotificationRepo();
    }
  }

  Future<void> createNotification(
      User user, NotificationType type, NotificationPayload payload);

  Stream<List<Notification>> getNotifications(User user);

  Future<void> deleteNotifications(Notification notificationId);
}
