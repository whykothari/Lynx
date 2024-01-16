import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/screens/profile/edit_profile.dart';
import 'package:lynx/screens/profile/view_profile.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ShowProfileWidget extends StatelessWidget {
  final Function changeOption;
  const ShowProfileWidget({super.key, required this.changeOption});

  static const String routeName = '/profile';

  @override
  Widget build(BuildContext context) {
    final screenHeight = 100.h;

    // return Scaffold(
    return DefaultTabController(
      // extendBodyBehindAppBar: true,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => changeOption(0),
          ),
          centerTitle: true,
          title: SizedBox(
            height: screenHeight / 15,
            child: Image.asset(
              'assets/images/logo_black.png',
              fit: BoxFit.fitHeight,
            ),
          ),
          backgroundColor: const Color(0xFFD7CCB5),
          elevation: 0,
          bottom: const TabBar(
            tabs: [
              Tab(
                text: 'View Profile',
              ),
              Tab(
                text: 'Edit Profile',
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoading) {
                return LoadingWidget.white;
              }
              if (state is ProfileLoaded) {
                return const TabBarView(
                  children: <Widget>[
                    ViewProfileWidget(),
                    EditProfileWidget(),
                  ],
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
