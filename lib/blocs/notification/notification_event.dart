part of 'notification_bloc.dart';

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object> get props => [];
}

class LoadNotifications extends NotificationEvent {
  final User? user;
  const LoadNotifications({required this.user});

  @override
  List<Object> get props => [];
}

class UpdateNotifications extends NotificationEvent {
  final List<Notification> notifications;

  const UpdateNotifications({required this.notifications});

  @override
  List<Object> get props => [notifications];
}

class AcceptNotification extends NotificationEvent {
  final GroupInviteNotificationPayload payload;
  final User user;
  const AcceptNotification({required this.payload, required this.user});

  @override
  List<Object> get props => [];
}
