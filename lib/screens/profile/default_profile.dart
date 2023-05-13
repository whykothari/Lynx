import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/blocs/group/group_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:lynx/widgets/user_header.dart';
import '../../repositories/repositories.dart'; // Add this import for the ProfileMenu widget

class UserHeader extends StatelessWidget {
  final String userName;

  UserHeader({required this.userName});

  @override
  Widget build(BuildContext context) {
    Color goldColor = Color(0xffD4AF37); // Custom gold color

    return Container(
      height: MediaQuery.of(context).size.height * 0.12,
      width: double.infinity,
      color: goldColor,
      child: Center(
        child: Text(
          userName,
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String routeName = '/profile';

  static Route route() => MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) {
        print(BlocProvider.of<AuthCubit>(context).state);

        return const ProfileScreen();
      });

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
  children: <Widget>[
    Container(
      child: Column(
        children: [
          UserHeader(userName: state.user.name),
          SizedBox(height: margin),
          SizedBox(height: margin),
          SizedBox(height: margin),
          Container(
            child: Image.network(state.user.profilePicture!,
                height: 300, width: 300),
          ),
          SizedBox(height: margin),
          ProfileMenu(), // Add the ProfileMenu widget here
          SizedBox(height: margin),
          TextInput(
            inputLabel: "Name",
            onSubmitted: (value) {},
          ),
          SizedBox(height: margin),
          TextInput(
            inputLabel: "Home",
            onSubmitted: (value) {},
          ),
        ],
      ),
    ),
    Container(
      child: Column(
        children: [
          UserHeader(userName: state.user.name),
          SizedBox(height: margin),
          SizedBox(height: margin),
          SizedBox(height: margin),
          Container(
            child: Image.network(state.user.profilePicture!,
                height: 300, width: 300),
          ),
          Expanded(
            child: Column(
              children: [
                UserHeader(userName: state.user.name),
                Text(
                  "Profile Screen of ${state.user.name}",
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700),
                ),
                Text(
                  "Age-${state.user.age}",
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700),
                ),
                Text(
                  "Hometown-${state.user.hometown}",
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700),
                ),
                Text(
                  "Occupation-${state.user.occupation}",
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700),
                ),
                Text(
                  "School-${state.user.school}",
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700),
                ),
                Text(
                  "Sex-${state.user.sex}",
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700),
                ),
                Button(() {
                  context.read<GroupBloc>().add(SignOutGroup());

                  BlocProvider.of<AuthCubit>(context)
                      .signOut()
                      .then((ctx) => Navigator.of(context)
                          .pushNamedAndRemoveUntil(
                              SplashScreen.routeName,
                              (route) => false));
                }, "Sign Out")
              ],
            ),
          ),
        ],
      ),
    ),
  ],
);
