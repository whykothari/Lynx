import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/groups/create_group.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/bottom_nav.dart';
import 'package:lynx/widgets/button.dart';

class GroupsScreen extends StatelessWidget {
  const GroupsScreen({super.key});

  static const String routeName = '/groups';

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const GroupsScreen(),
      );

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: SizedBox(
            height: screenHeight / 15,
            child: Image.asset(
              'assets/images/logo_black.png',
              fit: BoxFit.fitHeight,
            ),
          ),
          backgroundColor: Color(0xFFA89686),
          elevation: 0,
          bottom: TabBar(
            tabs: [
              Tab(
                text: 'Group Chat',
              ),
              Tab(
                text: 'Edit Group',
              ),
            ],
          ),
        ),
        // body: SafeArea(
        //   child: const TabBarView(
        body: TabBarView(
          children: <Widget>[
            Container(
              child: Column(
                children: [
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  // TODO: If no group
                  Text("No friends have accepted your invite yet"),
                ],
              ),
            ),
            Container(
              child: Column(
                children: <Widget>[
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  Text(
                    "What are you looking to do?",
                    style: TextStyle(
                      fontSize: textSize / 45,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  Divider(
                    thickness: textSize / 300,
                    indent: screenWidth / 10,
                    endIndent: screenWidth / 10,
                  ),
                  Container(
                    child: SizedBox(
                      height: screenHeight / 20,
                      width: screenWidth - screenWidth / 5,
                      child: TextButton(
                        onPressed: () {},
                        child: Text('Activities'),
                      ),
                    ),
                  ),
                  Divider(
                    thickness: textSize / 300,
                    indent: screenWidth / 10,
                    endIndent: screenWidth / 10,
                  ),
                  Container(
                    child: SizedBox(
                      height: screenHeight / 20,
                      width: screenWidth - screenWidth / 5,
                      child: TextButton(
                        onPressed: () {},
                        child: Text('Neighbourhood'),
                      ),
                    ),
                  ),
                  Divider(
                    thickness: textSize / 300,
                    indent: screenWidth / 10,
                    endIndent: screenWidth / 10,
                  ),
                  Container(
                    child: SizedBox(
                      height: screenHeight / 20,
                      width: screenWidth - screenWidth / 5,
                      child: TextButton(
                        onPressed: () {},
                        child: Text('Group Name'),
                      ),
                    ),
                  ),
                  Divider(
                    thickness: textSize / 300,
                    indent: screenWidth / 10,
                    endIndent: screenWidth / 10,
                  ),
                  Container(
                    child: SizedBox(
                      height: screenHeight / 20,
                      width: screenWidth - screenWidth / 5,
                      child: TextButton(
                        onPressed: () {},
                        child: Text('Gender Preference'),
                      ),
                    ),
                  ),
                  Divider(
                    thickness: textSize / 300,
                    indent: screenWidth / 10,
                    endIndent: screenWidth / 10,
                  ),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  SizedBox(height: margin),
                  Text(
                    "Add friends",
                    style: TextStyle(
                      fontSize: textSize / 45,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      // const TabBarView(
      //   children: [

      //     Text("bye"),
      //   ],
      // ),
    );

    // return Scaffold(
    //   extendBodyBehindAppBar: true,
    //   appBar: AppBar(
    //     // title: const Text("LYNX"),
    //     title: Container(
    //       width: 50,
    //       child: Image.asset('assets/images/logo_black.png'),
    //     ),
    //     backgroundColor: const Color(0x00000000),
    //     elevation: 0,
    //     centerTitle: true,
    //     // bottom: TabBar(
    //     //   tabs: [
    //     //     Tab(
    //     //       text: 'Group Chat',
    //     //     ),
    //     //     Tab(
    //     //       text: 'Edit Group',
    //     //     ),
    //     //   ],
    //     // ),
    //     actions: [
    //       IconButton(
    //           onPressed: () => Navigator.of(context).pushNamed(
    //                 CreateGroup.routeName,
    //               ),
    //           icon: Icon(
    //             Icons.add,
    //             color: Colors.brown.shade400,
    //           ))
    //     ],
    //   ),
    // body: SafeArea(
    //   child: Column(
    //     children: [],
    //   ),
    // child: Column(
    //   mainAxisAlignment: MainAxisAlignment.start,
    //   children: [
    //     Container(
    //       margin: const EdgeInsets.only(top: 100),
    //       child: Image.asset('assets/images/placeholder.png'),
    //     ),
    //     const Expanded(
    //       child: Align(
    //         // alignment: Alignment.bottomCenter,
    //         child: Text(
    //           "Groups Screen",
    //           // TODO: fontSize should be proportional to screen size
    //           style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
    //         ),
    //       ),
    //     ),
    //     const Expanded(
    //       child: Align(
    //         // alignment: Alignment.bottomCenter,
    //         child:
    //             Text("LYNX creates in person connections between groups."),
    //       ),
    //     ),
    //     // const Text("LYNX creates in person connections between groups."),
    //     Button(
    //         () => {
    //               Navigator.push(
    //                 context,
    //                 MaterialPageRoute(
    //                   builder: (context) =>
    //                       BlocProvider.of<AuthCubit>(context).state
    //                               is AuthLoggedOutState
    //                           ? const SplashScreen()
    //                           : const BottomNav(),
    //                   // StreamBuilder(
    //                   //   stream: FirebaseAuth.instance.authStateChanges(),
    //                   //   builder: (context, snapshot) {
    //                   //     if (snapshot.hasData) {
    //                   //       return const CreateProfile();
    //                   //     } else {
    //                   //       return const RegisterScreen();
    //                   //     }
    //                   //   },
    //                   // ),
    //                 ),
    //               ),
    //             },
    //         "Groups"),
    //     // Button(() => Navigator.of(context).pushNamed(ChatsScreen.routeName),
    //     //     "Next"),
    //     // Button(() => Navigator.of(context).pop(), "Back"),
    //     // Expanded(
    //     //   child: Align(
    //     //     alignment: Alignment.bottomCenter,
    //     //     child: OutlinedButton(
    //     //       onPressed: () {
    //     //         Navigator.push(
    //     //           context,
    //     //           MaterialPageRoute(
    //     //               builder: (context) => const RegisterScreen()),
    //     //         );
    //     //       },
    //     //       child: const Text("Get Started"),
    //     //     ),
    //     //   ),
    //     // ),
    //     // const SizedBox(height: 50),
    //   ],
    // ),
    // ),
    // );
  }
}
