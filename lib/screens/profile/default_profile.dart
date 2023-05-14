import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:lynx/blocs/profile/profile_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/blocs/group/group_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';
import '../../repositories/repositories.dart';
class DefaultScreen extends StatelessWidget {
  const DefaultScreen({Key? key});
  static const String routeName = '/profile';
  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) {
          print(BlocProvider.of<AuthCubit>(context).state);
          return const ProfileScreen();
        },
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
          title: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoaded) {
                return Text(
                  state.user.name,
                  style: const TextStyle(
                    fontSize: 38.29,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
          backgroundColor: const Color(0xFFF9D76B),
          elevation: 0,
          toolbarHeight: 90,
          bottom: const TabBar(
            tabs: [
              Tab(
                text: '',
              ),
              Tab(
                text: '',
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is ProfileLoaded) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: margin),
                      SizedBox(height: margin),
                      SizedBox(height: margin),
                      Container(
                        child: Image.network(
                          state.user.profilePicture!,
                          height: screenHeight / 3.2,
                          width: screenWidth,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: margin),
                      ListTile(
                        title: Text('Edit Profile'),
                        trailing: Icon(Icons.arrow_forward),
                        onTap: () {
                          // Handle Edit Profile tap
                        },
                      ),
                      ListTile(
                        title: Text('Group Preferences'),
                        trailing: Icon(Icons.arrow_forward),
                        onTap: () {
                          // Handle Group Preferences tap
                        },
                      ),
                      ListTile(
                        title: Text('My Friends'),
                        trailing: Icon(Icons.arrow_forward),
                        onTap: () {
                          // Handle My Friends tap
                        },
                      ),
                      ListTile(
                        title: Text('Settings'),
                        trailing: Icon(Icons.arrow_forward),
                        onTap: () {
                          // Handle Settings tap
                        },
                      ),
                        ListTile(
                        title: Row(
                            children:  [
                              Text('Active'),
                              const SizedBox(width: 16),
                              Expanded(
                                 child: Text(
                                   "Turn on to let your friends know you're currently open for lynx",
                                    style: TextStyle(fontSize: 12),
                                     ),
          ),
        ],
      ),
                        trailing: Switch(
                        value: true, // You can change this to a variable to control the state
                        onChanged: (bool value) {
                                                          // Handle switch onChanged event
                                          },
                         activeColor: Colors.green,
                            )
                      ),
                    ],
                  ),
                );
              } else {
                return const Center(child: Text("Something went wrong"));
              }
            },
          ),
        ),
      ),
    );
  }
}