import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';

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
          color: Color(0xFF006666),
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
        height: 150,
        width: 150,
        child: Image.network(
            member['profilePicture'].isEmpty
                ? "http:/https://avatars.githubusercontent.com/u/13423041?s=400&v=4"
                : member['profilePicture'],
            fit: BoxFit.cover),
      ),
      back: Container(
        width: 150,
        height: 150,
        decoration: const BoxDecoration(
          color: Color(0xFFA89686),
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('${member["name"]}, ${member["age"]}',
                style: Theme.of(context).textTheme.titleMedium),
            Text('Location: ${member["location"]}',
                style: Theme.of(context).textTheme.titleSmall),
            Text('Work: ${member["occupation"]}',
                style: Theme.of(context).textTheme.titleSmall),
            Text('School: ${member["school"]}',
                style: Theme.of(context).textTheme.titleSmall),
          ],
        ),
      ),
    );
  }
}
