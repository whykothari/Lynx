import 'package:lynx/models/notifications/notification.dart';
import 'package:lynx/models/notifications/notification_payload.dart';

class GroupInviteNotificationPayload extends NotificationPayload {
  final String groupId;
  final String groupName;
  final String inviterId;
  final String inviterName;

  GroupInviteNotificationPayload(
      {required this.groupId,
      required this.groupName,
      required this.inviterId,
      required this.inviterName});

  factory GroupInviteNotificationPayload.fromJson(Map<String, dynamic> json) {
    return GroupInviteNotificationPayload(
      groupId: json['group_id'],
      groupName: json['group_name'],
      inviterId: json['inviter_id'],
      inviterName: json['inviter_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'group_id': groupId,
      'group_name': groupName,
      'inviter_id': inviterId,
      'inviter_name': inviterName,
    };
  }

  NotificationPayload copyWith() {
    return GroupInviteNotificationPayload(
      groupId: groupId,
      groupName: groupName,
      inviterId: inviterId,
      inviterName: inviterName,
    );
  }

  void handleNotification() {}

  List<Object?> get props => [groupId, groupName, inviterId, inviterName];
}
