import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/blocs/group/group_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

import '../../repositories/repositories.dart';

import '../../repositories/repositories.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String routeName = '/profile';

  static Route route() => MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) {
        print(BlocProvider.of<AuthCubit>(context).state);

        return const ProfileScreen();
      }
      //   return BlocProvider.of<AuthCubit>(context).state is AuthLoggedOutState
      //       ? const SplashScreen()
      //       : BlocProvider.of<AuthCubit>(context).state
      //               is AuthNewUserRegistrationState
      //           ? const CreateProfile()
      //           : BlocProvider<ProfileBloc>(
      //               create: (context) => ProfileBloc(
      //                 authCubit: BlocProvider.of<AuthCubit>(context),
      //                 databaseRepository: context.read<DatabaseRepository>(),
      //                 locationRepository: context.read<LocationRepository>(),
      //               )..add(
      //                   LoadProfile(
      //                       userId: (BlocProvider.of<AuthCubit>(context).state
      //                               as AuthLoggedInState)
      //                           .user
      //                           .uid),
      //                 ),
      //               child: const ProfileScreen(),
      //             );
      // },
      );

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;

    // return Scaffold(
    return DefaultTabController(
      // extendBodyBehindAppBar: true,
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
                text: 'Edit Profile',
              ),
              Tab(
                text: 'View Profile',
              ),
            ],
          ),
        ),
      
        body: SafeArea(
          child: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is ProfileLoaded) {
                return TabBarView(
                  // length: 2,
                  // child: Scaffold(
                  // body: TabBarView(
                  children: <Widget>[
                    Container(
                      child: Column(
                        children: [
                          SizedBox(height: margin),
                          SizedBox(height: margin),
                          SizedBox(height: margin),
                          Container(
                            // show image from url
                            child: Image.network(state.user.profilePicture!,
                                height: 300, width: 300),
                            // Image.asset(state.user.profilePicture!),
                          ),
                          IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.add_a_photo_outlined,
                                color: Colors.black,
                              )
                            ),
                          SizedBox(height: margin),
                          TextInput(
                            inputLabel: "Name",
                            // textEditController: nameController,
                            onSubmitted: (value) {},
                          ),
                          SizedBox(height: margin),
                          TextInput(
                            inputLabel: "Gender",
                            // textEditController: nameController,
                            onSubmitted: (value) {},
                          ),
                          SizedBox(height: margin),
                          TextInput(
                            inputLabel: "Birthday",
                            // textEditController: nameController,
                            onSubmitted: (value) {},
                          ),
                          SizedBox(height: margin),
                          TextInput(
                            inputLabel: "Hometown",
                            // textEditController: nameController,
                            onSubmitted: (value) {},
                          ),
                           SizedBox(height: margin),
                          TextInput(
                            inputLabel: "Occupation",
                            // textEditController: nameController,
                            onSubmitted: (value) {},
                          ),
                          SizedBox(height: margin),
                          SizedBox(height: margin),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                                foregroundColor: Colors.white,
                                backgroundColor: Color(0xFFA89686
                                )
                            ),
                            onPressed: () { },
                            child: Text('Update'),
                          )
                        ],
                      ),
                    ),
                    Container(
                      child: Column(
                        children: [
                          SizedBox(height: margin),
                          SizedBox(height: margin),
                           Text(
                                  "${state.user.name}, ${state.user.age}",
                                  // TODO: fontSize should be proportional to screen size
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700),
                                ),
                          SizedBox(height: margin),
                          Container(
                            // show image from url
                            child: Image.network(state.user.profilePicture!,
                                height: 300, width: 300),
                            // Image.asset(state.user.profilePicture!),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              // alignment: Alignment.bottomCenter,
                              children: [
                                SizedBox(height: margin),
                                SizedBox(height: margin),
                                Text.rich(
                                  textAlign: TextAlign.left,
                                  TextSpan(
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                    children: [
                                      WidgetSpan(
                                        child: Icon(Icons.home, color: Colors.grey),
                                      ),
                                      TextSpan(text: ' ${state.user.hometown}'),
                                    ],
                                  ),
                                ),
                                SizedBox(height: margin/3),
                                Text.rich(
                                  textAlign: TextAlign.left,
                                  TextSpan(
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                    children: [
                                      WidgetSpan(
                                        child: Icon(Icons.work, color: Colors.grey),
                                      ),
                                      TextSpan(text: ' ${state.user.occupation}'),
                                    ],
                                  ),
                                ),
                                SizedBox(height: margin/3),
                                 Text.rich(
                                  textAlign: TextAlign.left,
                                  TextSpan(
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                    children: [
                                      WidgetSpan(
                                        child: Icon(Icons.school, color: Colors.grey),
                                      ),
                                      TextSpan(text: ' ${state.user.school}'),
                                    ],
                                  ),
                                ),
                                SizedBox(height: margin/3),
                                Text.rich(
                                  textAlign: TextAlign.left,
                                  TextSpan(
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                    children: [
                                      WidgetSpan(
                                        child: Icon(Icons.person, color: Colors.grey),
                                      ),
                                      TextSpan(text: ' ${state.user.sex}'),
                                    ],
                                  ),
                                ),
                                SizedBox(height: margin),
                                SizedBox(height: margin),
                                Container(
                                height: 20,
                                width: 300,
                                child:
                                  Text(
                                    "What am I like on a night out?",
                                    // TODO: fontSize should be proportional to screen size
                                    style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                
                                Container(
                                height: 150,
                                width: 300,
                                decoration: BoxDecoration(color: Color(0xFFA89686),
                                borderRadius: BorderRadius.circular(10)),
                                child:
                                Text(
                                  " Filler text for user input ",
                                  // TODO: fontSize should be proportional to screen size
                                  style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700),
                                  textAlign: TextAlign.left,
                                ),
                              )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  //   ),
                  // ),
                );
                // return Column(
                //   mainAxisAlignment: MainAxisAlignment.start,
                //   children: [
                //     SizedBox(
                //       child: Image.network(state.user.profilePicture!,
                //           height: 300, width: 300),
                //     ),
                //     // Container(
                //     //   margin: const EdgeInsets.only(top: 50),
                //     //   // show image from url
                //     //   child: Image.network(state.user.profilePicture!,
                //     //       height: 300, width: 300),
                //     //   // Image.asset(state.user.profilePicture!),
                //     // ),
                //     Expanded(
                //       child: Column(
                //           // alignment: Alignment.bottomCenter,
                //           children: [
                //             Text(
                //               "Profile Screen of ${state.user.name}",
                //               // TODO: fontSize should be proportional to screen size
                //               style: const TextStyle(
                //                   fontSize: 20, fontWeight: FontWeight.w700),
                //             ),
                //             Text(
                //               "Age-${state.user.age}",
                //               // TODO: fontSize should be proportional to screen size
                //               style: const TextStyle(
                //                   fontSize: 20, fontWeight: FontWeight.w700),
                //             ),
                //             Text(
                //               "Hometown-${state.user.hometown}",
                //               // TODO: fontSize should be proportional to screen size
                //               style: const TextStyle(
                //                   fontSize: 20, fontWeight: FontWeight.w700),
                //             ),
                //             Text(
                //               "Occupation-${state.user.occupation}",
                //               // TODO: fontSize should be proportional to screen size
                //               style: const TextStyle(
                //                   fontSize: 20, fontWeight: FontWeight.w700),
                //             ),
                //             Text(
                //               "School-${state.user.school}",
                //               // TODO: fontSize should be proportional to screen size
                //               style: const TextStyle(
                //                   fontSize: 20, fontWeight: FontWeight.w700),
                //             ),
                //             Text(
                //               "Sex-${state.user.sex}",
                //               // TODO: fontSize should be proportional to screen size
                //               style: const TextStyle(
                //                   fontSize: 20, fontWeight: FontWeight.w700),
                //             ),
                //           ]),
                //     ),
                //     const Expanded(
                //       child: Align(
                //         // alignment: Alignment.bottomCenter,
                //         child: Text(
                //             "LYNX creates in person connections between groups."),
                //       ),
                //     ),
                //     Button(
                //         () => BlocProvider.of<AuthCubit>(context).signOut().then(
                //               (ctx) => Navigator.of(context)
                //                   .pushNamedAndRemoveUntil(
                //                       SplashScreen.routeName, (route) => false),
                //             ),
                //         "Sign Out"),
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
                // );
              } else {
                return const Center(child: Text("Something went wrong"));
              }
            },
          ),
        ),
      ),
      // ),
    );
  }
}
