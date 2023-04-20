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
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        // title: const Text("LYNX"),
        title: Container(
          width: 50,
          child: Image.asset('assets/images/logo_black.png'),
        ),
        backgroundColor: const Color(0x00000000),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(left:25, bottom:25, right:25, top: 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Notifications",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(
                  height:15
                ),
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

