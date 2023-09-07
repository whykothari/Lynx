import 'package:lynx/models/notifications/group_invite_notification_payload.dart';
import 'package:lynx/models/notifications/new_match_notification_payload.dart';
import 'package:lynx/models/notifications/notification.dart';

abstract class NotificationPayload {
  NotificationPayload();

  factory NotificationPayload.fromJson(
      Map<String, dynamic> json, NotificationType type) {
    switch (type) {
      case NotificationType.groupInvite:
        return GroupInviteNotificationPayload.fromJson(json);
      case NotificationType.match:
        return NewMatchNotificationPayload.fromJson(json);
      default:
        throw Exception('Invalid notification type');
    }
  }

  Map<String, dynamic> toJson();

  void handleNotification();

  List<Object?> get props;

  NotificationPayload copyWith();
}
