part of 'notification_bloc.dart';

abstract class NotificationState extends Equatable {
  const NotificationState();

  @override
  List<Object> get props => [];
}

class NotificationLoading extends NotificationState {}

class NotificationLoaded extends NotificationState {
  final List<models.Notification> notifications;

  const NotificationLoaded(
      {this.notifications = const <models.Notification>[]});

  @override
  List<Object> get props => [notifications];
}

class NotificationUnavailable extends NotificationState {}

class NotificationAccepted extends NotificationState {}
