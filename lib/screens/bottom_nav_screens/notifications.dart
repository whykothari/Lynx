import 'package:flutter/material.dart';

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
                title: Transform(
                  transform: Matrix4.translationValues(-13, 0.0, 0.0),
                  child: Text("Maggie Lin",
                      style: TextStyle(fontSize: 20, color: Colors.black)),
                ),
                // const Text("Maggie Lin",
                //   maxLines: 1),
                //   titleTextStyle: Theme.of(context)
                //       .textTheme
                //       .titleLarge!
                //       .copyWith(color: Colors.black),
                subtitle: Transform(
                  transform: Matrix4.translationValues(-13, 0.0, 0.0),
                  child: Text("New Friend Request",
                      style: TextStyle(fontSize: 14, color: Colors.blueGrey)),
                ),
                // Text("Friend Request",
                // maxLines: 1),
                // subtitleTextStyle: Theme.of(context)
                //     .textTheme
                //     .titleMedium!
                //     .copyWith(color: Colors.blueGrey),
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
                title: Transform(
                  transform: Matrix4.translationValues(-13, 0.0, 0.0),
                  child: Text("Tyler Ross",
                      style: TextStyle(fontSize: 20, color: Colors.black)),
                ),
                subtitle: Transform(
                  transform: Matrix4.translationValues(-13, 0.0, 0.0),
                  child: Text("New Group Invite",
                      style: TextStyle(fontSize: 14, color: Colors.blueGrey)),
                ),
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
                title: Transform(
                  transform: Matrix4.translationValues(-13, 0.0, 0.0),
                  child: Text("Bar Hopping",
                      style: TextStyle(fontSize: 20, color: Colors.black)),
                ),
                subtitle: Transform(
                  transform: Matrix4.translationValues(-13, 0.0, 0.0),
                  child: Text("New Ping Request",
                      style: TextStyle(fontSize: 14, color: Colors.blueGrey)),
                ),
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
                title: Transform(
                  transform: Matrix4.translationValues(-13, 0.0, 0.0),
                  child: Text("Midtown Links",
                      style: TextStyle(fontSize: 20, color: Colors.black)),
                ),
                subtitle: Transform(
                  transform: Matrix4.translationValues(-13, 0.0, 0.0),
                  child: Text("Tyrone invited you!",
                      style: TextStyle(fontSize: 14, color: Colors.blueGrey)),
                ),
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
