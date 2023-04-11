import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:lynx/widgets/custom_button.dart';

class GroupInviteNotification extends StatefulWidget {
  const GroupInviteNotification({Key? key}) : super(key: key);

  @override
  State<GroupInviteNotification> createState() =>
      _GroupInviteNotificationState();
}

class _GroupInviteNotificationState extends State<GroupInviteNotification> {
  bool accept = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          height: 80,
          width: 80,
          child: Stack(children: const[
            Padding(
              padding: EdgeInsets.only(left: 10),
              child: CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage ("assets/images/placeholder.png")
              ),
            ),
            Positioned(
              bottom: 10,
              child: CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage ("assets/images/placeholder.png")
                      ),
            )
          ]
          )
        ),
        const SizedBox(
          width: 15,
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Midtown Ragers",
              style: Theme.of(context)
                  .textTheme
                  .titleLarge!
                  .copyWith(color: Colors.black),
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              "Tyrone invited you!",
              style: Theme.of(context)
                  .textTheme
                  .titleMedium!
                  .copyWith(color: Colors.grey),
            ),
          ],
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(left: accept == false ? 40 : 20),
            child: CustomButton(
              height: 40,
              color: accept == false ? Color(0xFFA89686) : Colors.white,
              textColor: accept == false ? Colors.white : Colors.black,
              onTap: () {
                setState(() {
                  accept = !accept;
                });
              },
              text: "Accept",
            ),
          ),
        ),
      ],
    );
  }
}