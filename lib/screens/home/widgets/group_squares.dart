import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/screens/home/widgets/group_info_widget.dart';
import 'package:lynx/screens/home/widgets/group_members_widget.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:swipe_widget/swipe_widget.dart';

import 'package:lynx/blocs/blocs.dart';

import 'package:lynx/models/group.dart';

import 'group_member_card_widget.dart';

class GroupSquares extends StatelessWidget {
  final Group group;

  const GroupSquares({
    super.key,
    required this.group,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> members = group.members;
    return SwipeWidget(
      onSwipeRight: () =>
          context.read<SwipeBloc>().add(SwipeRight(group: group)),
      onSwipeLeft: () => context.read<SwipeBloc>().add(SwipeLeft(group: group)),
      child: Container(
        color: Colors.black,
        padding: EdgeInsets.only(top: 18.h),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Column(
              children: [
                Text(
                  group.name.isNotEmpty ? group.name : 'No Name',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    color: Color(0xFFD7CCB5),
                  ),
                ),
                Text(
                  '${group.members.length} People',
                  style: const TextStyle(
                    fontSize: 20,
                    color: Color(0xFFD7CCB5),
                  ),
                ),
                GroupMembersWidget(members: members),
              ],
            ),
            Positioned(
              bottom: 0,
              child: GroupInfoWidget(
                group: group,
              ),
            )
          ],
        ),
      ),
    );
  }
}
