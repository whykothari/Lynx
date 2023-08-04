import 'package:flutter/material.dart';
import 'package:lynx/widgets/notifications/custom_friend_notification.dart';
import 'package:lynx/widgets/notifications/group_invite_notification.dart';
import 'package:lynx/widgets/notifications/ping_notification.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  static const String routeName = '/notifications';

  static Widget notificationScreen() {
    return const NotificationsScreen();
  }

  // static Route route() => MaterialPageRoute(
  //       settings: const RouteSettings(name: routeName),
  //       builder: (context) => const NotificationsScreen(),
  //     );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey.shade200,
        appBar: AppBar(
          backgroundColor: const Color(0xFFA89686),
          automaticallyImplyLeading: false,
          title: const Text(
            'Notifications',
          ),
        ),
        body: SingleChildScrollView(
            child: Padding(
          padding:
              const EdgeInsets.only(left: 25, bottom: 25, right: 25, top: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("NEW", style: Theme.of(context).textTheme.titleLarge!),
              const SizedBox(height: 15),
              ListTile(
                leading: CircleAvatar(
                    radius: 30,
                    backgroundImage:
                        AssetImage("assets/images/placeholder.png")),
                title: const Text("Maggie Lin",
                maxLines: 1),
                titleTextStyle: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(color: Colors.black),
                subtitle: const Text("Friend Request",
                maxLines: 1),
                subtitleTextStyle: Theme.of(context)
                    .textTheme
                    .titleMedium!
                    .copyWith(color: Colors.blueGrey),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.check,
                          color: Color(0xFFA89686),
                        )),
                    IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.close,
                          color: Colors.red,
                        ))
                  ],
                ),
              contentPadding: EdgeInsets.only(),
              visualDensity: VisualDensity.comfortable,
              horizontalTitleGap: 20,
              isThreeLine: false,
              ),
              ListTile(
                leading: CircleAvatar(
                    radius: 30,
                    backgroundImage:
                        AssetImage("assets/images/placeholder.png")),
                title: const Text("Tyler Ross",
                maxLines: 1),
                titleTextStyle: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(color: Colors.black),
                subtitle: const Text("Group Invite",
                maxLines: 1),
                subtitleTextStyle: Theme.of(context)
                    .textTheme
                    .titleMedium!
                    .copyWith(color: Colors.blueGrey),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.check,
                          color: Color(0xFFA89686),
                        )),
                    IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.close,
                          color: Colors.red,
                        ))
                  ],
                ),
              visualDensity: VisualDensity.comfortable,
              contentPadding: EdgeInsets.only(),
              horizontalTitleGap: 20,
              isThreeLine: false,
              ),
              ListTile(
                leading: Stack(children: const [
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
                ]),
                title: const Text("Bar Hopping LES",
                maxLines: 1,), 
                titleTextStyle: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(color: Colors.black),
                subtitle: const Text("New Ping Request",
                maxLines: 1,),
                subtitleTextStyle: Theme.of(context)
                    .textTheme
                    .titleMedium!
                    .copyWith(color: Colors.blueGrey),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.check,
                          color: Color(0xFFA89686),
                        )),
                    IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.close,
                          color: Colors.red,
                        ))
                  ],
                ),
              contentPadding: EdgeInsets.only(),
              visualDensity: VisualDensity.comfortable,
              horizontalTitleGap: 20,
              isThreeLine: false,
              ),
              ListTile(
                leading: Stack(children: const [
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
                ]),
                title: const Text("Midtown Ragers",
                maxLines: 1),
                titleTextStyle: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(color: Colors.black),
                subtitle: const Text("Tyrone Invited you!",
                maxLines: 1),
                subtitleTextStyle: Theme.of(context)
                    .textTheme
                    .titleMedium!
                    .copyWith(color: Colors.blueGrey),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.check,
                          color: Color(0xFFA89686),
                        )),
                    IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.close,
                          color: Colors.red,
                        ))
                  ],
                ),
              contentPadding: EdgeInsets.only(),
              visualDensity: VisualDensity.comfortable,
              horizontalTitleGap: 20,
              isThreeLine: false,
              ),
            ],
          ),
        )));
  }
}
