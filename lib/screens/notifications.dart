import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/blocs/notification/notification_bloc.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/screens/notifications/group_invite_notification.dart';
import 'package:lynx/screens/notifications/notification_unavailable.dart';
import 'package:lynx/models/models.dart' as models;
import 'package:lynx/widgets/widgets.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  static const String routeName = '/notifications';

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => notificationScreen(),
      );

  static Widget notificationScreen() {
    return BlocProvider<NotificationBloc>(
      create: (context) => NotificationBloc(
        authBloc: context.read<AuthBloc>(),
        notificationRepository: context.read<NotificationRepository>(),
      )..add(
          LoadNotifications(user: context.read<AuthBloc>().state.user),
        ),
      child: const NotificationsScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationBloc, NotificationState>(
      builder: (context, state) {
        if (state is NotificationLoading) {
          return Scaffold(
            body: LoadingWidget.white,
          );
        } else if (state is NotificationLoaded) {
          final List<models.Notification> notifications = state.notifications;
          // (state as NotificationLoaded).notifications;
          return Scaffold(
            backgroundColor: Colors.grey.shade200,
            appBar: AppBar(
              backgroundColor: const Color(0xFFD7CCB5),
              title: const Text(
                'Notifications',
              ),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 25, bottom: 25, right: 25, top: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("NEW GROUP INVITES",
                        style: Theme.of(context).textTheme.titleLarge!),
                    const SizedBox(height: 15),
                    // map notifications to GroupInviteNotification for each notification
                    Column(
                      children: notifications
                          .map(
                            (notification) => GroupInviteNotification(
                              notification: notification,
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
          );
        } else if (state is NotificationUnavailable) {
          // TODO: Add a screen for when there are no notifications
          return const NotificationUnavailableScreen();
        } else if (state is NotificationAccepted) {
          // TODO: Refactor notification screen navigation
          // Very bad practice, causes exception.

          WidgetsBinding.instance
              .addPostFrameCallback((_) => Navigator.of(context).pop());
          return LoadingWidget.white;
        } else {
          return const Text(
            'Something went wrong!',
            style: TextStyle(color: Color(0xFFD7CCB5)),
          );
        }
      },
    );
  }
}
