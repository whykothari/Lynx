import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swipe_widget/swipe_widget.dart';

import 'package:lynx/blocs/blocs.dart';

import 'package:lynx/models/group.dart';

import 'group_member_card_widget.dart';

class GroupSquares extends StatelessWidget {
  final Group group;

  const GroupSquares({
    Key? key,
    required this.group,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>>? members = group.members;
    return SwipeWidget(
      onSwipeRight: () =>
          BlocProvider.of<SwipeBloc>(context).add(SwipeRight(group: group)),
      onSwipeLeft: () =>
          BlocProvider.of<SwipeBloc>(context).add(SwipeLeft(group: group)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          SizedBox(
            height: 450,
            width: 400,
            child: ListView.builder(
              itemCount: (members!.length / 2).ceil(),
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
                  return Column(
                    children: [
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          MemberCardViewWidget(member: rowCards[0]),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                }
                return Column(
                  children: [
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const SizedBox(width: 30),
                        MemberCardViewWidget(member: rowCards[0]),
                        const SizedBox(width: 40),
                        MemberCardViewWidget(member: rowCards[1]),
                        const SizedBox(width: 30),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(group.name, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('${group.location}',
                  style: TextStyle(color: Colors.black.withOpacity(1.0))),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                  iconSize: 50.0,
                  onPressed: () => BlocProvider.of<SwipeBloc>(context)
                      .add(SwipeLeft(group: group)),
                  icon: const Icon(
                    Icons.close,
                    color: Colors.red,
                  )),
              const SizedBox(
                width: 150,
                height: 150,
              ),
              IconButton(
                  iconSize: 50.0,
                  onPressed: () => BlocProvider.of<SwipeBloc>(context)
                      .add(SwipeRight(group: group)),
                  icon: const Icon(
                    Icons.notifications,
                    color: Colors.green,
                  )),
            ],
          ),
        ],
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
