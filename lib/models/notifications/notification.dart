// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:lynx/models/notifications/notification_payload.dart';

import 'new_match_notification_payload.dart';

enum NotificationType { groupInvite, match }

class Notification extends Equatable {
  final String userId;
  final NotificationType type;
  final NotificationPayload payload;
  final bool isSeen;
  final DateTime createdAt;

  const Notification({
    required this.userId,
    required this.type,
    required this.payload,
    this.isSeen = false,
    required this.createdAt,
  });

  factory Notification.fromJson(Map<String, dynamic> json) {
    // List<String> memberIds = (json['memberIds'] as List)
    //     .map((memberId) => memberId as String)
    //     .toList();

    // List<String> memberGroupIds = (json['memberGroupIds'] as List)
    //     .map((memberGroupId) => memberGroupId as String)
    //     .toList();

    // List<types.Message> messages = (json['messages'] as List)
    //     .map((message) => types.Message.fromJson(message))
    //     .toList();

    // messages.sort((a, b) => b.createdAt!.compareTo(a.createdAt!));

    return Notification(
      userId: json['user_id'],
      type: NotificationType.values[json['type']],
      payload: NotificationPayload.fromJson(
          json['payload'] as Map<String, dynamic>,
          NotificationType.values[json['type']]),
      isSeen: json['is_seen'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'type': type.index,
      'payload': payload.toJson(),
      'is_seen': isSeen,
      'created_at': createdAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [userId, type, payload];
}
