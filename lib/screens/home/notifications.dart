import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/custom_friend_notification.dart';
import 'package:lynx/widgets/group_invite_notification.dart';
import 'package:lynx/widgets/ping_notification.dart';
import 'package:lynx/widgets/widgets.dart';


class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  static const String routeName = '/notifications';

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const NotificationsScreen(),
      );

 @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Color(0xFFA89686),
        title: const Text(
          'Notifications',
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 25, bottom: 25, right: 25, top: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
              "NEW",
              style: Theme.of(context)
              .textTheme
              .titleLarge!
                    ),
              const SizedBox(height: 15),
              CustomPingNotifcation(),
              CustomFriendNotification(),
              GroupInviteNotification(),
            ],
          ),
        ),
      ),
    );
  }
}

