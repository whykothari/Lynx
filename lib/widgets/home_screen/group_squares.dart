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
    return
    SwipeWidget(
      onSwipeRight: () =>
          BlocProvider.of<SwipeBloc>(context).add(SwipeRight(group: group)),
      onSwipeLeft: () =>
          BlocProvider.of<SwipeBloc>(context).add(SwipeLeft(group: group)),
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              width: 0,
              height: 20,
            ),
            for(int i = 0; i < 2; i++)...[     
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for(int i = 0; i < 2; i++)...[ 
                      const SizedBox(
                      width: 20,
                      height: 0,),
                    FlipCard(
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
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const <Widget>[
                            Image(
                              image:
                                  AssetImage("assets/images/placeholder_pfp.png"),
                            ),
                          ],
                        ),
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
                            Text('User_Name, User_Age',
                                style: Theme.of(context).textTheme.titleMedium),
                            Text('User_Hometown',
                                style: Theme.of(context).textTheme.titleSmall),
                            Text('User_Occupation',
                                style: Theme.of(context).textTheme.titleSmall),
                            Text('User_School',
                                style: Theme.of(context).textTheme.titleSmall),
                          ],
                        ),
                      ),
                    ), 
                     const SizedBox(
                      width: 20,
                      height: 0,
                    ),
                    ],
                   ],
                ),
              const SizedBox(
              width: 0,
              height: 20,
            ),
            ],

           

            const SizedBox(
              width: 0,
              height: 20,
            ),

            Row(
              
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${group.location}',
                    style: Theme.of(context).textTheme.titleSmall!),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${group.distancePreference}',
                    style: Theme.of(context).textTheme.titleSmall!),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${group.interests}',
                    style: TextStyle(color: Colors.black.withOpacity(1.0))),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                    iconSize: 48.0,
                    onPressed: () {},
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
                    onPressed: () {},
                    icon: const Icon(
                      Icons.notifications,
                      color: Colors.green,
                    )),
              ],
            ),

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