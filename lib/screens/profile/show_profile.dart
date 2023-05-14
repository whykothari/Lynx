import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/blocs/group/group_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/profile/edit_profile.dart';
import 'package:lynx/screens/profile/view_profile.dart';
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
          backgroundColor: const Color(0xFFA89686),
          elevation: 0,
          bottom: const TabBar(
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
                EditScreen(),
                ViewScreen(),    
                  ],
                  //   ),
                  // ),
                );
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
