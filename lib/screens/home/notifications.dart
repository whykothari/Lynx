import 'package:flutter/material.dart';
import 'package:lynx/widgets/notifications/custom_friend_notification.dart';
import 'package:lynx/widgets/notifications/group_invite_notification.dart';
import 'package:lynx/widgets/notifications/ping_notification.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  static const String routeName = '/notifications';

  static Widget notificationScreen() {
    return const NotificationsScreen();
  }

  // static Route route() => MaterialPageRoute(
  //       settings: const RouteSettings(name: routeName),
  //       builder: (context) => const NotificationsScreen(),
  //     );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: const Color(0xFFA89686),
        automaticallyImplyLeading: false,
        title: const Text(
          'Notifications',
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.only(left: 25, bottom: 25, right: 25, top: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("NEW", style: Theme.of(context).textTheme.titleLarge!),
              const SizedBox(height: 15),
              const CustomPingNotifcation(),
              const CustomFriendNotification(),
              const GroupInviteNotification(),
            ],
          ),
        ),
      ),
    );
  }
}
