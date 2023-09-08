import 'package:equatable/equatable.dart';
import 'package:lynx/models/notifications/notification_payload.dart';

enum NotificationType { groupInvite, match }

class Notification extends Equatable {
  final String id;
  final String userId;
  final NotificationType type;
  final NotificationPayload payload;
  bool isSeen;
  final DateTime createdAt;

  Notification({
    required this.id,
    required this.userId,
    required this.type,
    required this.payload,
    this.isSeen = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Notification.fromJson(Map<String, dynamic> json) {
    return Notification(
      id: json["id"],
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
      'id': id,
      'user_id': userId,
      'type': type.index,
      'payload': payload.toJson(),
      'is_seen': isSeen,
      'created_at': createdAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [id, userId, type, payload, createdAt];
}
