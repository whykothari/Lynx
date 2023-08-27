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