import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/widgets/profile/edit_profile.dart';
import 'package:lynx/widgets/profile/view_profile.dart';

class ShowProfileWidget extends StatelessWidget {
  const ShowProfileWidget({super.key});

  static const String routeName = '/profile';

  static Route route() => MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) {
        print(BlocProvider.of<AuthCubit>(context).state);
        return const ShowProfileWidget();
      });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    // return Scaffold(
    return DefaultTabController(
      // extendBodyBehindAppBar: true,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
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
                return const TabBarView(
                  children: <Widget>[
                    EditProfileWidget(),
                    ViewProfileWidget(),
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
