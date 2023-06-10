import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/home_screen/group_squares.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:flip_card/flip_card.dart';
import 'package:flutter_swipable/flutter_swipable.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home';

  static Route route() {
    return MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) {
        print(BlocProvider.of<AuthCubit>(context).state);

        return BlocProvider.of<AuthCubit>(context).state is AuthLoggedOutState
            ? const SplashScreen()
            : BlocProvider.of<AuthCubit>(context).state
                    is AuthNewUserRegistrationState
                ? const RegisterName()
                : const BottomNav();
      },
    );
  }

  @override _HomeScreenState createState() => _HomeScreenState();
}

  class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        title: SizedBox(
          height: screenHeight / 15,
          child: Image.asset(
            'assets/images/logo_black.png',
            fit: BoxFit.fitHeight,
          ),
        ),
        backgroundColor: const Color(0xFFA89686),
        elevation: 0,
      ),
      body: SafeArea(child: Container(height: 900,
      width: 900,
      child: Stack(children: [
        GroupSquares(),
        GroupSquares(),
        GroupSquares()
      ]
      )
      )
      )
         );
  }
}
      // SafeArea(
      // child: 
    // Column(
    //       crossAxisAlignment: CrossAxisAlignment.center,
    //       children: [
    //         SizedBox(width: 0, height: 20,),
    //         Row(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //            FlipCard(
    //     direction: FlipDirection.HORIZONTAL,
    //     side: CardSide.FRONT,
    //     speed: 1000,
    //     onFlipDone: (status) {
    //       print(status);
    //     },
    //     front: Container(
    //       decoration: BoxDecoration(
    //         color: Color(0xFF006666),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Image(image: AssetImage("assets/images/placeholder_pfp.png"),),
    //         ],
    //       ),
    //     ),
    //     back: Container(
    //       width: 150,
    //       height: 150,
    //       decoration: BoxDecoration(
    //         color: Color(0xFFA89686),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Text('User_Name, User_Age', style: Theme.of(context).textTheme.titleMedium),
    //           Text('User_Hometown',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_Occupation',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_School',
    //               style: Theme.of(context).textTheme.titleSmall),
    //         ],
    //       ),
    //     ),
    //   ),

    //   SizedBox(width: 20, height: 0,),

    //             FlipCard(
    //     direction: FlipDirection.HORIZONTAL,
    //     side: CardSide.FRONT,
    //     speed: 1000,
    //     onFlipDone: (status) {
    //       print(status);
    //     },
    //     front: Container(
    //       decoration: BoxDecoration(
    //         color: Color(0xFF006666),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Image(image: AssetImage("assets/images/placeholder_pfp.png"),),
    //         ],
    //       ),
    //     ),
    //     back: Container(
    //       width: 150,
    //       height: 150,
    //       decoration: BoxDecoration(
    //         color: Color(0xFFA89686),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Text('User_Name, User_Age', style: Theme.of(context).textTheme.titleMedium),
    //           Text('User_Hometown',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_Occupation',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_School',
    //               style: Theme.of(context).textTheme.titleSmall),
    //         ],
    //       ),
    //     ),
    //   ),
    //           ],
    //         ),

    // SizedBox(width: 0, height: 20,),

    // Row(
    //   mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //            FlipCard(
    //     direction: FlipDirection.HORIZONTAL,
    //     side: CardSide.FRONT,
    //     speed: 1000,
    //     onFlipDone: (status) {
    //       print(status);
    //     },
    //     front: Container(
    //       decoration: BoxDecoration(
    //         color: Color(0xFF006666),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Image(image: AssetImage("assets/images/placeholder_pfp.png"),),
    //         ],
    //       ),
    //     ),
    //     back: Container(
    //       width: 150,
    //       height: 150,
    //       decoration: BoxDecoration(
    //         color: Color(0xFFA89686),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Text('User_Name, User_Age', style: Theme.of(context).textTheme.titleMedium),
    //           Text('User_Hometown',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_Occupation',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_School',
    //               style: Theme.of(context).textTheme.titleSmall),
    //         ],
    //       ),
    //     ),
    //   ),

    //   SizedBox(width: 20, height: 0,),

    //             FlipCard(
    //     direction: FlipDirection.HORIZONTAL,
    //     side: CardSide.FRONT,
    //     speed: 1000,
    //     onFlipDone: (status) {
    //       print(status);
    //     },
    //     front: Container(
    //       decoration: BoxDecoration(
    //         color: Color(0xFF006666),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Image(image: AssetImage("assets/images/placeholder_pfp.png"),),
    //         ],
    //       ),
    //     ),
    //     back: Container(
    //       width: 150,
    //       height: 150,
    //       decoration: BoxDecoration(
    //         color: Color(0xFFA89686),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Text('User_Name, User_Age', style: Theme.of(context).textTheme.titleMedium),
    //           Text('User_Hometown',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_Occupation',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_School',
    //               style: Theme.of(context).textTheme.titleSmall),
    //         ],
    //       ),
    //     ),
    //   ),
    //           ],
    //         ),

    // SizedBox(width: 0, height: 20,),

    //         Row(
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //             Text("Group_Neighborhood",
    //             style: Theme.of(context).textTheme.titleSmall!),
    //           ],
    //         ),
    //         Row(
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //             Text("Distance_Away",
    //             style: Theme.of(context).textTheme.titleSmall!),
    //           ],
    //         ),
    //         Row(
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //             IconButton(
    //               onPressed: () {},
    //               icon: const Icon(
    //                 Icons.close,
    //                 color: Colors.red,
    //               )
    //               ),
    //             Text("      Activity_Tags      ",
    //             style: TextStyle(color: Colors.black.withOpacity(1.0))
    //             ),
    //             IconButton(
    //               onPressed: () {},
    //               icon: const Icon(
    //                 Icons.notifications,
    //                 color: Colors.green,
    //               )
    //               ),
    //           ],
    //         ),
    //         Row(
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //             IconButton(
    //               icon: const Icon(Icons.arrow_back, color: Colors.black),
    //               onPressed: () => Navigator.of(context).pop(),
    //             ),
    //             IconButton(
    //               icon: const Icon(Icons.arrow_forward, color: Colors.black),
    //               onPressed: () => Navigator.of(context).pop(),
    //             ),
    //           ],
    //         ),
            
    //       ],
    //     )
    //     )
    //   SafeArea(
    //     child: Column(
    //       crossAxisAlignment: CrossAxisAlignment.center,
    //       children: [
    //         SizedBox(width: 0, height: 20,),
    //         Row(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //            FlipCard(
    //     direction: FlipDirection.HORIZONTAL,
    //     side: CardSide.FRONT,
    //     speed: 1000,
    //     onFlipDone: (status) {
    //       print(status);
    //     },
    //     front: Container(
    //       decoration: BoxDecoration(
    //         color: Color(0xFF006666),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Image(image: AssetImage("assets/images/placeholder_pfp.png"),),
    //         ],
    //       ),
    //     ),
    //     back: Container(
    //       width: 150,
    //       height: 150,
    //       decoration: BoxDecoration(
    //         color: Color(0xFFA89686),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Text('User_Name, User_Age', style: Theme.of(context).textTheme.titleMedium),
    //           Text('User_Hometown',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_Occupation',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_School',
    //               style: Theme.of(context).textTheme.titleSmall),
    //         ],
    //       ),
    //     ),
    //   ),

    //   SizedBox(width: 20, height: 0,),

    //             FlipCard(
    //     direction: FlipDirection.HORIZONTAL,
    //     side: CardSide.FRONT,
    //     speed: 1000,
    //     onFlipDone: (status) {
    //       print(status);
    //     },
    //     front: Container(
    //       decoration: BoxDecoration(
    //         color: Color(0xFF006666),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Image(image: AssetImage("assets/images/placeholder_pfp.png"),),
    //         ],
    //       ),
    //     ),
    //     back: Container(
    //       width: 150,
    //       height: 150,
    //       decoration: BoxDecoration(
    //         color: Color(0xFFA89686),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Text('User_Name, User_Age', style: Theme.of(context).textTheme.titleMedium),
    //           Text('User_Hometown',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_Occupation',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_School',
    //               style: Theme.of(context).textTheme.titleSmall),
    //         ],
    //       ),
    //     ),
    //   ),
    //           ],
    //         ),

    // SizedBox(width: 0, height: 20,),

    // Row(
    //   mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //            FlipCard(
    //     direction: FlipDirection.HORIZONTAL,
    //     side: CardSide.FRONT,
    //     speed: 1000,
    //     onFlipDone: (status) {
    //       print(status);
    //     },
    //     front: Container(
    //       decoration: BoxDecoration(
    //         color: Color(0xFF006666),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Image(image: AssetImage("assets/images/placeholder_pfp.png"),),
    //         ],
    //       ),
    //     ),
    //     back: Container(
    //       width: 150,
    //       height: 150,
    //       decoration: BoxDecoration(
    //         color: Color(0xFFA89686),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Text('User_Name, User_Age', style: Theme.of(context).textTheme.titleMedium),
    //           Text('User_Hometown',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_Occupation',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_School',
    //               style: Theme.of(context).textTheme.titleSmall),
    //         ],
    //       ),
    //     ),
    //   ),

    //   SizedBox(width: 20, height: 0,),

    //             FlipCard(
    //     direction: FlipDirection.HORIZONTAL,
    //     side: CardSide.FRONT,
    //     speed: 1000,
    //     onFlipDone: (status) {
    //       print(status);
    //     },
    //     front: Container(
    //       decoration: BoxDecoration(
    //         color: Color(0xFF006666),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Image(image: AssetImage("assets/images/placeholder_pfp.png"),),
    //         ],
    //       ),
    //     ),
    //     back: Container(
    //       width: 150,
    //       height: 150,
    //       decoration: BoxDecoration(
    //         color: Color(0xFFA89686),
    //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
    //       ),
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: <Widget>[
    //           Text('User_Name, User_Age', style: Theme.of(context).textTheme.titleMedium),
    //           Text('User_Hometown',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_Occupation',
    //               style: Theme.of(context).textTheme.titleSmall),
    //           Text('User_School',
    //               style: Theme.of(context).textTheme.titleSmall),
    //         ],
    //       ),
    //     ),
    //   ),
    //           ],
    //         ),

    // SizedBox(width: 0, height: 20,),

    //         Row(
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //             Text("Group_Neighborhood",
    //             style: Theme.of(context).textTheme.titleSmall!),
    //           ],
    //         ),
    //         Row(
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //             Text("Distance_Away",
    //             style: Theme.of(context).textTheme.titleSmall!),
    //           ],
    //         ),
    //         Row(
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //             IconButton(
    //               onPressed: () {},
    //               icon: const Icon(
    //                 Icons.close,
    //                 color: Colors.red,
    //               )
    //               ),
    //             Text("      Activity_Tags      ",
    //             style: TextStyle(color: Colors.black.withOpacity(1.0))
    //             ),
    //             IconButton(
    //               onPressed: () {},
    //               icon: const Icon(
    //                 Icons.notifications,
    //                 color: Colors.green,
    //               )
    //               ),
    //           ],
    //         ),
    //         Row(
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //             IconButton(
    //               icon: const Icon(Icons.arrow_back, color: Colors.black),
    //               onPressed: () => Navigator.of(context).pop(),
    //             ),
    //             IconButton(
    //               icon: const Icon(Icons.arrow_forward, color: Colors.black),
    //               onPressed: () => Navigator.of(context).pop(),
    //             ),
    //           ],
    //         ),
            
      
    //         // const Text("LYNX creates in person connections between groups."),
    //         // Button(
    //         //     () => {
    //         //           Navigator.push(
    //         //             context,
    //         //             MaterialPageRoute(
    //         //               builder: (context) =>
    //         //                   BlocProvider.of<AuthCubit>(context).state
    //         //                           is AuthLoggedOutState
    //         //                       ? const SplashScreen()
    //         //                       : const BottomNav(),
    //         //               // StreamBuilder(
    //         //               //   stream: FirebaseAuth.instance.authStateChanges(),
    //         //               //   builder: (context, snapshot) {
    //         //               //     if (snapshot.hasData) {
    //         //               //       return const CreateProfile();
    //         //               //     } else {
    //         //               //       return const RegisterScreen();
    //         //               //     }
    //         //               //   },
    //         //               // ),
    //         //             ),
    //         //           ),
    //         //         },
    //         //     "Home"),
    //         // Button(() => BlocProvider.of<AuthCubit>(context).signOut(),
    //         // Button(() => FirebaseAuth.instance.signOut(), "Sign Out"),
    //         // Button(
    //         //     () => Navigator.of(context)
    //         //         .pushNamed(NotificationsScreen.routeName),
    //         //     "Next"),
    //         // Button(
    //         //     () =>
    //         //         Navigator.of(context).pop(),
    //         //     "Back"),
    //         // Expanded(
    //         //   child: Align(
    //         //     alignment: Alignment.bottomCenter,
    //         //     child: OutlinedButton(
    //         //       onPressed: () {
    //         //         Navigator.push(
    //         //           context,
    //         //           MaterialPageRoute(
    //         //               builder: (context) => const RegisterScreen()),
    //         //         );
    //         //       },
    //         //       child: const Text("Get Started"),
    //         //     ),
    //         //   ),
    //         // ),
    //         // const SizedBox(height: 50),
    //       ],
    //     ),
    //   ),
//     );
//   }
// }
