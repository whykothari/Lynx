import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class MemberCardViewWidget extends StatelessWidget {
  final Map<String, dynamic> member;

  const MemberCardViewWidget({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    return FlipCard(
      direction: FlipDirection.HORIZONTAL,
      side: CardSide.FRONT,
      speed: 10,
      onFlipDone: (status) {
        // print(status);
      },
      front: Container(
        decoration: const BoxDecoration(
          color: Color(0xFFD7CCB5),
          // borderRadius: BorderRadius.all(Radius.circular(16.0)),
        ),
        height: 150,
        width: 150,
        child: Image.network(
            member['profilePicture'].isEmpty
                ? "https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179"
                : member['profilePicture'],
            fit: BoxFit.fill),
      ),
      back: Container(
        width: 150,
        height: 150,
        decoration: const BoxDecoration(
          color: Color(0xFFD7CCB5),
          borderRadius: BorderRadius.all(Radius.circular(16.0)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            SizedBox(
              height: 1.h,
            ),
            Text('${member["name"]}, ${member["age"]}',
                style: Theme.of(context).textTheme.titleLarge),
            SizedBox(
              height: 3.h,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Location: ${member["location"]}',
                    style: Theme.of(context).textTheme.titleMedium),
                Text('Work: ${member["occupation"]}',
                    style: Theme.of(context).textTheme.titleMedium),
                Text('School: ${member["school"]}',
                    style: Theme.of(context).textTheme.titleMedium),
              ],
            )
          ],
        ),
      ),
    );
  }
}
