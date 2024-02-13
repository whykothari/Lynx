import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/blocs/notification/notification_bloc.dart';
import 'package:lynx/models/models.dart' as models;
import 'package:lynx/repositories/repositories.dart';

class GroupInviteNotification extends StatefulWidget {
  final models.Notification notification;
  const GroupInviteNotification({super.key, required this.notification});

  @override
  State<GroupInviteNotification> createState() =>
      _GroupInviteNotificationState();
}

class _GroupInviteNotificationState extends State<GroupInviteNotification> {
  bool accept = false;
  bool reject = false;
  @override
  Widget build(BuildContext context) {
    final models.Notification notification = widget.notification;
    final models.GroupInviteNotificationPayload payload =
        notification.payload as models.GroupInviteNotificationPayload;
    return ListTile(
      leading: const Stack(children: [
        Padding(
          padding: EdgeInsets.only(left: 10),
          child: CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage("assets/images/placeholder.png")),
        ),
        Positioned(
          bottom: 10,
          child: CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage("assets/images/placeholder.png")),
        )
      ]),
      title: Transform(
        transform: Matrix4.translationValues(-13, 0.0, 0.0),
        child: Text(
            payload.groupName != ''
                ? payload.groupName
                : "${payload.inviterName}'s Group",
            style: const TextStyle(fontSize: 20, color: Colors.black)),
      ),
      subtitle: Transform(
        transform: Matrix4.translationValues(-13, 0.0, 0.0),
        child: Text("${payload.inviterName} invited you!",
            style: const TextStyle(fontSize: 14, color: Colors.blueGrey)),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
              onPressed: () {
                context.read<NotificationBloc>().add(
                      AcceptNotification(
                          notification: widget.notification,
                          payload: payload,
                          user: (context.read<AuthBloc>().state).user!,
                          scaffoldMessenger: ScaffoldMessenger.of(context)),
                    );
                //context.read<NotificationRepository>().acceptGroupInvite(
                //    payload.groupId, (context.read<AuthBloc>().state).user!);
              },
              icon: const Icon(
                Icons.check,
                color: Color(0xFFD7CCB5),
              )),
          IconButton(
              onPressed: () =>
                  context.read<NotificationRepository>().rejectGroupInvite(
                        notification,
                      ),
              icon: const Icon(
                Icons.close,
                color: Colors.red,
              ))
        ],
      ),
      contentPadding: const EdgeInsets.only(),
      visualDensity: VisualDensity.comfortable,
      horizontalTitleGap: 20,
      isThreeLine: false,
    );
  }
}

// Expanded(
//   child: Padding(
//     padding: EdgeInsets.only(left: accept == false ? 40 : 20),
//     child: CustomButton(
//       height: 40,
//       color: accept == false ? Color(0xFFD7CCB5) : Colors.white,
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
//       color: reject == false ? Color(0xFFD7CCB5) : Colors.white,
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