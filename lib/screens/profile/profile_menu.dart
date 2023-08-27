import 'package:flutter/material.dart';

enum ProfileMenuOption { editProfile, groupPreferences, myFriends, settings }

class ProfileMenu extends StatelessWidget {
  const ProfileMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<ProfileMenuOption>(
      onSelected: (ProfileMenuOption result) {
        // Handle the selected menu option here
      },
      itemBuilder: (BuildContext context) =>
          <PopupMenuEntry<ProfileMenuOption>>[
        const PopupMenuItem<ProfileMenuOption>(
          value: ProfileMenuOption.editProfile,
          child: Text('Edit Profile'),
        ),
        const PopupMenuItem<ProfileMenuOption>(
          value: ProfileMenuOption.groupPreferences,
          child: Text('Group Preferences'),
        ),
        const PopupMenuItem<ProfileMenuOption>(
          value: ProfileMenuOption.myFriends,
          child: Text('My Friends'),
        ),
        const PopupMenuItem<ProfileMenuOption>(
          value: ProfileMenuOption.settings,
          child: Text('Settings'),
        ),
      ],
    );
  }
}
