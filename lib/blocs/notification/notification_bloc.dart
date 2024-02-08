import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/log.dart';
import 'package:lynx/models/models.dart' as models;
import 'package:lynx/repositories/notification/notifcation_repo_factory.dart';
import 'package:flutter/material.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final AuthBloc _authBloc;
  // GroupBloc _groupBloc;
  final NotificationRepository _notificationRepository;
  StreamSubscription? _authSubscription;
  // StreamSubscription? _groupSubscription;

  NotificationBloc({
    required AuthBloc authBloc,
    required NotificationRepository notificationRepository,
  })  : _authBloc = authBloc,
        _notificationRepository = notificationRepository,
        super(NotificationLoading()) {
    on<LoadNotifications>(_onLoadNotifications);
    on<UpdateNotifications>(_onUpdateNotifications);
    on<AcceptNotification>(_onAcceptNotification);

    _authSubscription = _authBloc.stream.listen((state) {
      logger.i("Notification bloc");
      if (state is AuthUserChanged && state.user != null) {
        add(LoadNotifications(user: state.user!));
      }
    });

    // _groupSubscription = _groupBloc.stream.listen((state) {
    //   if (state is GroupLoaded) {
    //     add(UpdateNotifications(groupId: state.group.id));
    //   }
    // });
  }

  void _onLoadNotifications(
    LoadNotifications event,
    Emitter<NotificationState> emit,
  ) {
    if (event.user != null) {
      emit(NotificationLoading());
      _notificationRepository
          .getNotifications(event.user!)
          .listen((notifications) {
        logger.i('Group Notifications : $notifications');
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

  void _onAcceptNotification(
    AcceptNotification event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoading());
    try {
      await _notificationRepository.acceptGroupInvite(
          event.payload.groupId, event.user);
      _notificationRepository.deleteNotifications(event.notification);
      // NOTE: Could get rid of snackbar but is helpful in the event
      // that popping the notification screen does not happen automatically.
      event.scaffoldMessenger.showSnackBar(
        SnackBar(
            content:
                Text("Accepted ${event.payload.inviterName}'s group invite")),
      );
      emit(NotificationAccepted());
    } catch (e) {
      loggerWS.e(e);
      add(LoadNotifications(user: event.user));
    }
  }

  @override
  Future<void> close() async {
    _authSubscription?.cancel();
    // _groupSubscription?.cancel();
    super.close();
  }
}
