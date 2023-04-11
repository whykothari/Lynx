import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:lynx/widgets/custom_button.dart';
import 'package:lynx/widgets/widgets.dart';

class CustomFriendNotification extends StatefulWidget {
  const CustomFriendNotification({super.key});

  @override
  State<CustomFriendNotification> createState() => 
  _CustomFriendNotificationState();
}

class _CustomFriendNotificationState extends State<CustomFriendNotification> {
  bool accept = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children:[
        SizedBox(
          height: 80,
          width: 80,
          child: Stack(children: const[
            Padding(
              padding: EdgeInsets.only(left: 0, top: 5),
              child: CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage ("assets/images/placeholder.png")
              ),
            ),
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
              "Maggie Lin",
              style: Theme.of(context)
              .textTheme
              .titleLarge!
              .copyWith(color: Colors.black),
            ),
              const SizedBox(
                height: 5
              ),
              Text(
                "New Friend Request", 
                style: Theme.of(context)
                  .textTheme
                  .titleMedium!
                  .copyWith(color: Colors.grey)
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
        )
      ]
    );
  }
}