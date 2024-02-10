part of 'notification_bloc.dart';

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object> get props => [];
}

class LoadNotifications extends NotificationEvent {
  final models.User? user;
  const LoadNotifications({required this.user});

  @override
  List<Object> get props => [];
}

class UpdateNotifications extends NotificationEvent {
  final List<models.Notification> notifications;

  const UpdateNotifications({required this.notifications});

  @override
  List<Object> get props => [notifications];
}

class AcceptNotification extends NotificationEvent {
  final models.Notification notification;
  final models.GroupInviteNotificationPayload payload;
  final models.User user;
  final ScaffoldMessengerState scaffoldMessenger;

  const AcceptNotification(
      {required this.notification,
      required this.payload,
      required this.user,
      required this.scaffoldMessenger});

  @override
  List<Object> get props => [];
}
