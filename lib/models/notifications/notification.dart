import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:lynx/models/notifications/group_invite_notification_payload.dart';
import 'package:lynx/models/notifications/notification_payload.dart';

enum NotificationType { groupInvite, match }

class Notification extends Equatable {
  final String id;
  final String userId;
  final NotificationType type;
  final NotificationPayload payload;
  final bool isSeen;
  final DateTime createdAt;

  Notification({
    required this.id,
    required this.userId,
    required this.type,
    required this.payload,
    this.isSeen = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // factory Notification.fromJson(Map<String, dynamic> json) {
  //   return Notification(
  //     id: json["id"],
  //     userId: json['user_id'],
  //     type: NotificationType.values[json['type']],
  //     payload: NotificationPayload.fromJson(
  //         json['payload'] as Map<String, dynamic>,
  //         NotificationType.values[json['type']]),
  //     isSeen: json['is_seen'],
  //     createdAt: DateTime.parse(json['created_at']),
  //   );
  // }

  static Notification empty = Notification(
    id: '',
    userId: '',
    type: NotificationType.groupInvite,
    payload: GroupInviteNotificationPayload(
        groupId: '', groupName: '', inviterId: '', inviterName: ''),
    isSeen: false,
  );

  /// Get user from Firebase snapshot
  static Notification fromSnapshot(DocumentSnapshot snap) {
    var data = snap.data() as Map<String, dynamic>?;
    if (data == null) {
      return Notification.empty;
    }
    // List<String> usergenderPreference = ['Male', 'Female', 'Other'];
    // List<int> userAgeRangePreference = [16, 23];
    // int userDistancePreference = 10;

    // if (data != null) {
    //   usergenderPreference = (data['genderPreference'] == null)
    //       ? usergenderPreference
    //       : (data['genderPreference'] as List)
    //           .map((gender) => gender as String)
    //           .toList();
    //   userAgeRangePreference = (data['ageRangePreference'] == null)
    //       ? userAgeRangePreference
    //       : (data['ageRangePreference'] as List)
    //           .map((age) => age as int)
    //           .toList();
    //   userDistancePreference = (data['distancePreference'] == null)
    //       ? userDistancePreference
    //       : data['distancePreference'];
    // }

    Notification notification = Notification(
      id: snap.id,
      userId: snap['user_id'],
      type: NotificationType.values[snap['type']],
      payload: NotificationPayload.fromJson(
          snap['payload'] as Map<String, dynamic>,
          NotificationType.values[snap['type']]),
      isSeen: snap['isSeen'],
      createdAt: DateTime.parse(snap['createdAt']),
    );
    return notification;
  }

  Notification copyWith({
    String? id,
    String? userId,
    NotificationType? type,
    NotificationPayload? payload,
    bool? isSeen,
    DateTime? createdAt,
  }) {
    return Notification(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        type: type ?? this.type,
        payload: payload ?? this.payload,
        isSeen: isSeen ?? this.isSeen,
        createdAt: createdAt ?? this.createdAt);
  }

  Map<String, dynamic> toMap() {
    return {
      'user_id': userId,
      'type': type.index,
      'payload': payload.toJson(),
      'isSeen': isSeen,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [id, userId, type, payload, createdAt];
}
