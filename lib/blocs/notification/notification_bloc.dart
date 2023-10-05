import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/notification/notifcation_repo_factory.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final ProfileBloc _profileBloc;
  final NotificationRepository _notificationRepository;

  NotificationBloc({
    required ProfileBloc profileBloc,
    required NotificationRepository notificationRepository,
  })  : _profileBloc = profileBloc,
        _notificationRepository = notificationRepository,
        super(NotificationLoading()) {
    on<LoadNotifications>(_onLoadNotifications);
    on<UpdateNotifications>(_onUpdateNotifications);
  }

  void _onLoadNotifications(
    LoadNotifications event,
    Emitter<NotificationState> emit,
  ) {
    if (_profileBloc.state is ProfileLoaded) {
      User user = (_profileBloc.state as ProfileLoaded).user;
      _notificationRepository.getNotifications(user).listen((notifications) {
        print('Group Notifications : $notifications');
        add(UpdateNotifications(notifications: notifications));
      });
    }
  }

  void _onUpdateNotifications(
    UpdateNotifications event,
    Emitter<NotificationState> emit,
  ) {
    if (event.notifications.isEmpty) {
      emit(NotificationUnavailable());
    } else {
      emit(NotificationLoaded(notifications: event.notifications));
    }
  }

  @override
  Future<void> close() async {
    super.close();
  }
}
