part of 'notification_bloc.dart';

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object> get props => [];
}

class LoadNotifications extends NotificationEvent {}

class UpdateNotifications extends NotificationEvent {
  final List<Notification> notifications;

  const UpdateNotifications({required this.notifications});

  @override
  List<Object> get props => [notifications];
}
