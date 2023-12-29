import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'group_member_card_widget.dart';

class GroupMembersWidget extends StatelessWidget {
  final List<Map<String, dynamic>> members;

  const GroupMembersWidget({super.key, required this.members});
  @override
  Widget build(BuildContext context) {
    final int itemCount = members.length;
    return SingleChildScrollView(
      child: SizedBox(
        height: 60.h,
        width: 100.h,
        child: GridView.builder(
          padding: const EdgeInsets.all(30.0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisSpacing: 25.0, // Space between tiles horizontally
            mainAxisSpacing: 25.0, // Space between tiles vertically
            childAspectRatio:
                1.0, // Adjust the ratio according to your item's needs
            crossAxisCount: 2,
          ),
          itemBuilder: (context, index) {
            if (itemCount % 2 != 0 && index == itemCount - 1) {
              // If there's an odd number of items and this is the last item
              // we use a Row to center the item.
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Flexible(
                    child: GridTile(
                      child: MemberCardViewWidget(
                          member:
                              members[index]), // Replace with your item widget
                    ),
                  ),
                ],
              );
            } else {
              // For all other items, we use a GridTile as usual.
              return GridTile(
                child: MemberCardViewWidget(
                    member: members[index]), // Replace with your item widget
              );
            }
          },
          itemCount: itemCount,
        ),
      ),
    );
  }
}
    //   SizedBox(
    //     height: 60.h,
    //     width: 100.h,
    //     child: ListView.builder(
    //       itemCount: (members.length / 2).ceil(),
    //       // padding: const EdgeInsets.all(10.0),
    //       itemBuilder: (BuildContext context, int rowIndex) {
    //         int startIndex = rowIndex * 2;
    //         int endIndex = startIndex + 2;
    //         if (endIndex > members.length) {
    //           endIndex = members.length;
    //         }
    //         List<Map<String, dynamic>> rowCards =
    //             members.sublist(startIndex, endIndex);
    //         if (rowCards.length == 1) {
    //           // Center align the single card in the last row
    //           return Row(
    //             mainAxisAlignment: MainAxisAlignment.center,
    //             children: [
    //               MemberCardViewWidget(member: rowCards[0]),
    //             ],
    //           );
    //         }
    //         return Row(
    //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    //           children: [
    //             MemberCardViewWidget(member: rowCards[0]),
    //             MemberCardViewWidget(member: rowCards[1]),
    //           ],
    //         );
    //       },
    //     ),
    //   ),
    // );
  // }
// }
