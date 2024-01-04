import '../../config/globals.dart' as globals;
import '/models/models.dart' as models;
import 'firebase_notification_repo.dart';
import 'mock_notification_repo.dart';

abstract class NotificationRepository {
  factory NotificationRepository() {
    if (globals.useMockDb == true) {
      return MockNotificationRepo();
    } else {
      return FirebaseNotificationRepo(false);
    }
  }

  Future<void> createNotification(models.User user,
      models.NotificationType type, models.NotificationPayload payload);

  Stream<List<models.Notification>> getNotifications(models.User user);

  Future<void> deleteNotifications(models.Notification notificationId);

  Future<void> acceptGroupInvite(String groupId, models.User user);

  Future<void> rejectGroupInvite(models.Notification notificationId);
}
