import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
    final screenHeight = 100.h;
    final screenWidth = 100.w;
    final List<Map<String, dynamic>>? members = group.members;
    return SwipeWidget(
      onSwipeRight: () =>
          context.read<SwipeBloc>().add(SwipeRight(group: group)),
      onSwipeLeft: () => context.read<SwipeBloc>().add(SwipeLeft(group: group)),
      child: Container(
        color: const Color(0xFFA89686),
        child: Padding(
          padding: EdgeInsets.only(bottom: 10.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    top: 50.0, right: 50.0, left: 50.0, bottom: 10.0),
                child: SizedBox(
                  height: 45.h,
                  width: 100.h,
                  child: ListView.builder(
                    itemCount: (members!.length / 2).ceil(),
                    // padding: const EdgeInsets.all(10.0),
                    itemBuilder: (BuildContext context, int rowIndex) {
                      int startIndex = rowIndex * 2;
                      int endIndex = startIndex + 2;
                      if (endIndex > members.length) {
                        endIndex = members.length;
                      }

                      List<Map<String, dynamic>> rowCards =
                          members.sublist(startIndex, endIndex);

                      if (rowCards.length == 1) {
                        // Center align the single card in the last row
                        return Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              MemberCardViewWidget(member: rowCards[0]),
                            ],
                          ),
                        );
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 10, bottom: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MemberCardViewWidget(member: rowCards[0]),
                            MemberCardViewWidget(member: rowCards[1]),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: Text(group.name,
                    style: Theme.of(context).textTheme.titleMedium),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: Text('${group.location}',
                    style: TextStyle(color: Colors.black.withOpacity(1.0))),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                      iconSize: 40.0,
                      onPressed: () => context
                          .read<SwipeBloc>()
                          .add(SwipeLeft(group: group)),
                      icon: const Icon(
                        Icons.close,
                        color: Colors.red,
                      )),
                  IconButton(
                      iconSize: 40.0,
                      onPressed: () => context
                          .read<SwipeBloc>()
                          .add(SwipeRight(group: group)),
                      icon: const Icon(
                        Icons.notifications,
                        color: Colors.green,
                      )),
                ],
              ),
            ],
          ),
        ),
      ),

      // Container(
      //   child: Column(
      //     crossAxisAlignment: CrossAxisAlignment.center,
      //     children: [
      //       Row(
      //         mainAxisAlignment: MainAxisAlignment.center,
      //         children: [
      //           Text('${group.location}',
      //               style: Theme.of(context).textTheme.titleSmall!),
      //         ],
      //       ),
      //       Row(
      //         mainAxisAlignment: MainAxisAlignment.center,
      //         children: [
      //           Text('${group.distancePreference}',
      //               style: Theme.of(context).textTheme.titleSmall!),
      //         ],
      //       ),
      //       Row(
      //         mainAxisAlignment: MainAxisAlignment.center,
      //         children: [
      //           Text('${group.interests}',
      //               style: TextStyle(color: Colors.black.withOpacity(1.0))),
      //         ],
      //       ),
      //       Row(
      //         mainAxisAlignment: MainAxisAlignment.center,
      //         children: [
      //           IconButton(
      //               iconSize: 48.0,
      //               onPressed: () {},
      //               icon: const Icon(
      //                 Icons.close,
      //                 color: Colors.red,
      //               )),
      //           const SizedBox(
      //             width: 80,
      //             height: 100,
      //           ),
      //           IconButton(
      //               iconSize: 48.0,
      //               onPressed: () {},
      //               icon: const Icon(
      //                 Icons.notifications,
      //                 color: Colors.green,
      //               )),
      //         ],
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
