import 'package:flutter/material.dart';

class CustomPingNotifcation extends StatefulWidget {
  const CustomPingNotifcation({Key? key}) : super(key: key);

  @override
  State<CustomPingNotifcation> createState() => _CustomPingNotifcationState();
}

class _CustomPingNotifcationState extends State<CustomPingNotifcation> {
  bool accept = false;
  bool reject = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(
            height: 80,
            width: 80,
            child: Stack(children: [
              Padding(
                padding: EdgeInsets.only(left: 10),
                child: CircleAvatar(
                    radius: 25,
                    backgroundImage:
                        AssetImage("assets/images/placeholder.png")),
              ),
              Positioned(
                bottom: 10,
                child: CircleAvatar(
                    radius: 25,
                    backgroundImage:
                        AssetImage("assets/images/placeholder.png")),
              )
            ])),
        const SizedBox(
          width: 0,
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Bar Hopping LES",
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge!
                      .copyWith(color: Colors.black),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "New Ping Request",
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium!
                      .copyWith(color: Colors.blueGrey),
                ),
              ],
            ),
          ],
        ),
        Expanded(
            child: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: IconButton(
                    onPressed: () {
                      setState(() {
                        accept = !accept;
                      });
                    },
                    icon: const Icon(
                      Icons.check,
                      color: Color(0xFFA89686),
                    )))),
        Expanded(
            child: Padding(
                padding: const EdgeInsets.only(left: 15),
                child: IconButton(
                    onPressed: () {
                      setState(() {
                        reject = !reject;
                      });
                    },
                    icon: const Icon(
                      Icons.close,
                      color: Colors.red,
                    )))),
      ],
    );
  }
}




//       IconButton(
    //           onPressed: () => Navigator.of(context).pushNamed(
    //                 CreateGroup.routeName,
    //               ),
    //           icon: Icon(
    //             Icons.add,
    //             color: Colors.brown.shade400,
    //           ))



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