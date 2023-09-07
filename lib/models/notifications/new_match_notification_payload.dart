import 'package:lynx/models/notifications/notification.dart';

import 'notification_payload.dart';

class NewMatchNotificationPayload extends NotificationPayload {
  final String matchedGroupId;
  final String matchedGroupName;

  NewMatchNotificationPayload(
      {required this.matchedGroupId, required this.matchedGroupName});

  factory NewMatchNotificationPayload.fromJson(Map<String, dynamic> json) {
    return NewMatchNotificationPayload(
      matchedGroupId: json['matched_group_id'],
      matchedGroupName: json['matched_group_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'matched_group_id': matchedGroupId,
      'matched_group_name': matchedGroupName,
    };
  }

  NotificationPayload copyWith() {
    return NewMatchNotificationPayload(
      matchedGroupId: matchedGroupId,
      matchedGroupName: matchedGroupName,
    );
  }

  void handleNotification() {}

  List<Object?> get props => [matchedGroupId, matchedGroupName];
}
