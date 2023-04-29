import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
      
        @override
        Widget build(BuildContext context) {
          return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(left:25, bottom:25, right:25, top: 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Settings",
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
        }
}