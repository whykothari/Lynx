
// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:swipe_widget/swipe_widget.dart';

import '../../models/group.dart';

class GroupSquares extends StatelessWidget {
  final Group group;

  const GroupSquares({
    Key? key,
    required this.group,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>>? members = group.members;
    return SwipeWidget(
      onSwipeRight: () =>
          BlocProvider.of<SwipeBloc>(context).add(SwipeRight(group: group)),
      onSwipeLeft: () =>
          BlocProvider.of<SwipeBloc>(context).add(SwipeLeft(group: group)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 200,
            width: 200,
            child: ListView.builder(
              itemCount: (members!.length / 2).ceil(),
              itemBuilder: (BuildContext context, int rowIndex) {
                int startIndex = rowIndex * 2;
                int endIndex = startIndex + 2;
                if (endIndex > members.length) {
                  endIndex = members.length;
                }

                List<Map<String, dynamic>> rowCards =
                    members.sublist(startIndex, endIndex);

                if (rowCards.length == 1) {
                  // Center align the single card in the last row
                  return Column(
                    children: [
                      const SizedBox(height: 30),
                      Row(
                        children: [
                          MemberCardViewWidget(member: rowCards[0]),
                        ],
                      ),
                      const SizedBox(height: 30),
                    ],
                  );
                }

                return Column(
                  children: [
                    const SizedBox(height: 30),
                    Row(
                      children: rowCards
                          .map((card) => MemberCardViewWidget(member: card))
                          .toList(),
                    ),
                    const SizedBox(height: 30),
                  ],
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('${group.location}',
                  style: Theme.of(context).textTheme.titleSmall!),
            ],
          ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     Text('${group.distancePreference}',
          //         style: Theme.of(context).textTheme.titleSmall!),
          //   ],
          // ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('${group.places}',
                  style: TextStyle(color: Colors.black.withOpacity(1.0))),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                  iconSize: 48.0,
                  onPressed: () => BlocProvider.of<SwipeBloc>(context)
                      .add(SwipeLeft(group: group)),
                  icon: const Icon(
                    Icons.close,
                    color: Colors.red,
                  )),
              const SizedBox(
                width: 80,
                height: 100,
              ),
              IconButton(
                  iconSize: 48.0,
                  onPressed: () => BlocProvider.of<SwipeBloc>(context)
                      .add(SwipeRight(group: group)),
                  icon: const Icon(
                    Icons.notifications,
                    color: Colors.green,
                  )),
            ],
          ),
        ],
      ),

      // Container(
      //   child: Column(
      //     crossAxisAlignment: CrossAxisAlignment.center,
      //     children: [
      //       Row(
      //         mainAxisAlignment: MainAxisAlignment.center,
      //         children: [
      //           Text('${group.location}',
      //               style: Theme.of(context).textTheme.titleSmall!),
      //         ],
      //       ),
      //       Row(
      //         mainAxisAlignment: MainAxisAlignment.center,
      //         children: [
      //           Text('${group.distancePreference}',
      //               style: Theme.of(context).textTheme.titleSmall!),
      //         ],
      //       ),
      //       Row(
      //         mainAxisAlignment: MainAxisAlignment.center,
      //         children: [
      //           Text('${group.interests}',
      //               style: TextStyle(color: Colors.black.withOpacity(1.0))),
      //         ],
      //       ),
      //       Row(
      //         mainAxisAlignment: MainAxisAlignment.center,
      //         children: [
      //           IconButton(
      //               iconSize: 48.0,
      //               onPressed: () {},
      //               icon: const Icon(
      //                 Icons.close,
      //                 color: Colors.red,
      //               )),
      //           const SizedBox(
      //             width: 80,
      //             height: 100,
      //           ),
      //           IconButton(
      //               iconSize: 48.0,
      //               onPressed: () {},
      //               icon: const Icon(
      //                 Icons.notifications,
      //                 color: Colors.green,
      //               )),
      //         ],
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}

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
                ? "http://www.gravatar.com/avatar/?d=identicon"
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

// const SizedBox(
                    //   width: 20,
                    //   height: 0,
                    // ),
                //     FlipCard(
                //       direction: FlipDirection.HORIZONTAL,
                //       side: CardSide.FRONT,
                //       speed: 10,
                //       onFlipDone: (status) {
                //         // print(status);
                //       },
                //       front: Container(
                //         decoration: const BoxDecoration(
                //           color: Color(0xFF006666),
                //           borderRadius: BorderRadius.all(Radius.circular(8.0)),
                //         ),
                //         child: Column(
                //           mainAxisAlignment: MainAxisAlignment.center,
                //           children: const <Widget>[
                //             Image(
                //               image:
                //                   AssetImage("assets/images/placeholder_pfp.png"),
                //             ),
                //           ],
                //         ),
                //       ),
                //       back: Container(
                //         width: 150,
                //         height: 150,
                //         decoration: const BoxDecoration(
                //           color: Color(0xFFA89686),
                //           borderRadius: BorderRadius.all(Radius.circular(8.0)),
                //         ),
                //         child: Column(
                //           mainAxisAlignment: MainAxisAlignment.center,
                //           children: <Widget>[
                //             Text('User_Name, User_Age',
                //                 style: Theme.of(context).textTheme.titleMedium),
                //             Text('User_Hometown',
                //                 style: Theme.of(context).textTheme.titleSmall),
                //             Text('User_Occupation',
                //                 style: Theme.of(context).textTheme.titleSmall),
                //             Text('User_School',
                //                 style: Theme.of(context).textTheme.titleSmall),
                //           ],
                //         ),
                //       ),
                //     ),

                 // const SizedBox(
            //   width: 0,
            //   height: 20,
            // ),

            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     FlipCard(
            //       direction: FlipDirection.HORIZONTAL,
            //       side: CardSide.FRONT,
            //       speed: 10,
            //       onFlipDone: (status) {
            //         // print(status);
            //       },
            //       front: Container(
            //         decoration: const BoxDecoration(
            //           color: Color(0xFF006666),
            //           borderRadius: BorderRadius.all(Radius.circular(8.0)),
            //         ),
            //         child: Column(
            //           mainAxisAlignment: MainAxisAlignment.center,
            //           children: const <Widget>[
            //             Image(
            //               image:
            //                   AssetImage("assets/images/placeholder_pfp.png"),
            //             ),
            //           ],
            //         ),
            //       ),
            //       back: Container(
            //         width: 150,
            //         height: 150,
            //         decoration: const BoxDecoration(
            //           color: Color(0xFFA89686),
            //           borderRadius: BorderRadius.all(Radius.circular(8.0)),
            //         ),
            //         child: Column(
            //           mainAxisAlignment: MainAxisAlignment.center,
            //           children: <Widget>[
            //             Text('User_Name, User_Age',
            //                 style: Theme.of(context).textTheme.titleMedium),
            //             Text('User_Hometown',
            //                 style: Theme.of(context).textTheme.titleSmall),
            //             Text('User_Occupation',
            //                 style: Theme.of(context).textTheme.titleSmall),
            //             Text('User_School',
            //                 style: Theme.of(context).textTheme.titleSmall),
            //           ],
            //         ),
            //       ),
            //     ),
            //     const SizedBox(
            //       width: 20,
            //       height: 0,
            //     ),
            //     FlipCard(
            //       direction: FlipDirection.HORIZONTAL,
            //       side: CardSide.FRONT,
            //       speed: 10,
            //       onFlipDone: (status) {
            //         // print(status);
            //       },
            //       front: Container(
            //         decoration: const BoxDecoration(
            //           color: Color(0xFF006666),
            //           borderRadius: BorderRadius.all(Radius.circular(8.0)),
            //         ),
            //         child: Column(
            //           mainAxisAlignment: MainAxisAlignment.center,
            //           children: const <Widget>[
            //             Image(
            //               image:
            //                   AssetImage("assets/images/placeholder_pfp.png"),
            //             ),
            //           ],
            //         ),
            //       ),
            //       back: Container(
            //         width: 150,
            //         height: 150,
            //         decoration: const BoxDecoration(
            //           color: Color(0xFFA89686),
            //           borderRadius: BorderRadius.all(Radius.circular(8.0)),
            //         ),
            //         child: Column(
            //           mainAxisAlignment: MainAxisAlignment.center,
            //           children: <Widget>[
            //             Text('User_Name, User_Age',
            //                 style: Theme.of(context).textTheme.titleMedium),
            //             Text('User_Hometown',
            //                 style: Theme.of(context).textTheme.titleSmall),
            //             Text('User_Occupation',
            //                 style: Theme.of(context).textTheme.titleSmall),
            //             Text('User_School',
            //                 style: Theme.of(context).textTheme.titleSmall),
            //           ],
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
            // const Text("LYNX creates in person connections between groups."),
            // Button(
            //     () => {
            //           Navigator.push(
            //             context,
            //             MaterialPageRoute(
            //               builder: (context) =>
            //                   BlocProvider.of<AuthCubit>(context).state
            //                           is AuthLoggedOutState
            //                       ? const SplashScreen()
            //                       : const BottomNav(),
            //               // StreamBuilder(
            //               //   stream: FirebaseAuth.instance.authStateChanges(),
            //               //   builder: (context, snapshot) {
            //               //     if (snapshot.hasData) {
            //               //       return const CreateProfile();
            //               //     } else {
            //               //       return const RegisterScreen();
            //               //     }
            //               //   },
            //               // ),
            //             ),
            //           ),
            //         },
            //     "Home"),
            // Button(() => BlocProvider.of<AuthCubit>(context).signOut(),
            // Button(() => FirebaseAuth.instance.signOut(), "Sign Out"),
            // Button(
            //     () => Navigator.of(context)
            //         .pushNamed(NotificationsScreen.routeName),
            //     "Next"),
            // Button(
            //     () =>
            //         Navigator.of(context).pop(),
            //     "Back"),
            // Expanded(
            //   child: Align(
            //     alignment: Alignment.bottomCenter,
            //     child: OutlinedButton(
            //       onPressed: () {
            //         Navigator.push(
            //           context,
            //           MaterialPageRoute(
            //               builder: (context) => const RegisterScreen()),
            //         );
            //       },
            //       child: const Text("Get Started"),
            //     ),
            //   ),
            // ),
            // const SizedBox(height: 50),