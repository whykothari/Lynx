import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'group_info_notch_clipper.dart';

class GroupInfoWidget extends StatelessWidget {
  final Group group;
  const GroupInfoWidget({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    final screenHeight = 100.h;
    final screenWidth = 100.w;
    return ClipPath(
      clipper: NotchClipper(),
      child: Container(
        padding: const EdgeInsets.only(top: 10),
        height: screenHeight * 0.18,
        width: screenWidth,
        color: const Color(0xFFD7CCB5),
        child: Column(
          children: [
            Text(
              group.location ?? 'City',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: CupertinoColors.black,
              ),
            ),
            SizedBox(height: 0.045 * screenHeight),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                    iconSize: 40.0,
                    onPressed: () =>
                        context.read<SwipeBloc>().add(SwipeLeft(group: group)),
                    icon: const Icon(
                      Icons.close,
                      color: Colors.black,
                    )),
                SizedBox(
                  width: screenWidth * 0.45,
                  child: Text(
                    (group.places != null && group.places!.isNotEmpty
                        ? group.places!.join(' | ')
                        : 'Not Decided'),
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      color: CupertinoColors.black,
                    ),
                  ),
                ),
                IconButton(
                  iconSize: 40.0,
                  onPressed: () =>
                      context.read<SwipeBloc>().add(SwipeRight(group: group)),
                  icon: const Icon(
                    Icons.notifications,
                    color: Colors.brown,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    // return Column(
    //   children: [
    //     Padding(
    //       padding: const EdgeInsets.only(bottom: 20.0),
    //       child:
    //           Text(group.name, style: Theme.of(context).textTheme.titleMedium),
    //     ),
    //     Padding(
    //       padding: const EdgeInsets.only(bottom: 20.0),
    //       child: Text('${group.location}',
    //           style: TextStyle(color: CupertinoColors.black.withOpacity(1.0))),
    //     ),
    //     Row(
    //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    //       children: [
    //         IconButton(
    //             iconSize: 40.0,
    //             onPressed: () =>
    //                 context.read<SwipeBloc>().add(SwipeRight(group: group)),
    //             icon: const Icon(
    //               Icons.notifications,
    //               color: CupertinoColors.green,
    //             )),
    //       ],
    //     ),
    //   ],
    // );
  }
}
