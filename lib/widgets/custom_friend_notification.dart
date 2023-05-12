import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:lynx/widgets/widgets.dart';

class CustomFriendNotification extends StatefulWidget {
  const CustomFriendNotification({super.key});

  @override
  State<CustomFriendNotification> createState() => 
  _CustomFriendNotificationState();
}

class _CustomFriendNotificationState extends State<CustomFriendNotification> {
  bool accept = false;
  bool reject = false;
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
          width: 0,
          ),
        Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Row(crossAxisAlignment : CrossAxisAlignment.start,
            children: [
              Text(
              "Maggie Lin",
              style: Theme.of(context)
              .textTheme
              .titleLarge!
              .copyWith(color: Colors.black),
            ),
            ],),
              const SizedBox(
                height: 5
              ),
              Row(
                crossAxisAlignment : CrossAxisAlignment.start,
                children: [
              Text(
              "New Friend Request",
              style: Theme.of(context)
              .textTheme
              .titleMedium!
              .copyWith(color: Colors.blueGrey),
            ),
            ],),

          ],
        ),
      Expanded(
          child: Padding(
            padding: EdgeInsets.only(left:20),
            child: IconButton(
               onPressed: () { setState(() {
                  accept = !accept;
                });
              },
              icon: Icon(
                 Icons.check,
                 color: Color(0xFFA89686),
              )
            )
          )
          ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(left:15),
          child:IconButton(
               onPressed: () { setState(() {
                  reject = !reject;
                });
              },
              icon: Icon(
                 Icons.close,
                 color: Colors.red,
              )
            )
          )
        ),
      ]
    );
  }
}



  // Expanded(
        //   child: Padding(
        //     padding: EdgeInsets.only(left: accept == false ? 40 : 20),
        //     child: CustomButton(
        //       height: 40,
        //       color: accept == false ? Color(0xFFA89686) : Colors.white,
        //       textColor: accept == false ? Colors.white : Colors.black,
        //       onTap: () {
        //         setState(() {
        //           accept = !accept;
        //         });
        //       },
        //       text: "Y",
        //     ),
        //   ),
        // ),
        // Expanded(
        //   child: Padding(
        //     padding: EdgeInsets.only(left: reject == false ? 40 : 20),
        //     child: CustomButton(
        //       height: 40,
        //       color: reject == false ? Color(0xFFA89686) : Colors.white,
        //       textColor: reject == false ? Colors.white : Colors.black,
        //       onTap: () {
        //         setState(() {
        //           reject = !reject;
        //         });
        //       },
        //       text: "N",
        //     ),
        //   ),
        // )