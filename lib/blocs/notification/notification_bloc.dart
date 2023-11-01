import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/notification/notifcation_repo_factory.dart';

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

    _authSubscription = _authBloc.stream.listen((state) {
      print("Notification bloc user: ${state.user}");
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
      _notificationRepository
          .getNotifications(event.user!)
          .listen((notifications) {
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
    _authSubscription?.cancel();
    // _groupSubscription?.cancel();
    super.close();
  }
}
