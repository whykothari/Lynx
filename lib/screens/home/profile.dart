import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:lynx/blocs/profile/profile_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/widgets/profile/settings.dart';
import 'package:lynx/widgets/profile/show_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  static const String routeName = '/user';
  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) {
          print(BlocProvider.of<AuthCubit>(context).state);
          return const ProfileScreen();
        },
      );

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedIndex = 0;

  void _onOptionSelected(dynamic index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  late List<Widget> tabs = <Widget>[
    OptionsWidgetList(changeOption: _onOptionSelected),
    const ShowProfileWidget(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(child: tabs[_selectedIndex]);
  }
}

class OptionsWidgetList extends StatelessWidget {
  final Function changeOption;
  const OptionsWidgetList({super.key, required this.changeOption});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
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
          backgroundColor: const Color(0xFFA89686),
          elevation: 0,
          toolbarHeight: 90,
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
                      Image.network(
                        state.user.profilePicture!,
                        height: screenHeight / 3.2,
                        width: screenWidth,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SingleChildScrollView(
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
                          SingleChildScrollView(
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
                                      TextSpan(text: '    ${state.user.hometown}'),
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
                                      TextSpan(text: '    ${state.user.occupation}'),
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
                                      TextSpan(text: '    ${state.user.school}'),
                                    ],
                                  ),
                                ),

                                Button(() {
                                  context
                                      .read<GroupBloc>()
                                      .add(const SignOutGroup());

                                  BlocProvider.of<AuthCubit>(context)
                                      .signOut()
                                      .then((ctx) => Navigator.of(context)
                                          .pushNamedAndRemoveUntil(
                                              SplashScreen.routeName,
                                              (route) => false));
                                }, "Sign Out"),

                                SizedBox(height: margin/3),
                                SizedBox(height: margin),
                                SizedBox(height: margin),
                                Container(
                            // show image from url
                            child: Image.network(state.user.profilePicture!,
                                height: 300, width: 300),
                            // Image.asset(state.user.profilePicture!),
                          ),
                              Container(
                                height: 20,
                                width: 300,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                      // ListTile(
                      //   title: const Text('Group Preferences'),
                      //   trailing: const Icon(Icons.arrow_forward),
                      //   onTap: () {
                      //     // Handle Group Preferences tap
                      //   },
                      // ),
                      // ListTile(
                      //   title: const Text('My Friends'),
                      //   trailing: const Icon(Icons.arrow_forward),
                      //   onTap: () {
                      //     // Handle My Friends tap
                      //   },
                      // ),
                      ListTile(
                        title: const Text('Settings'),
                        trailing: const Icon(Icons.arrow_forward),
                        onTap: () {
                          changeOption(2);
                        },
                      ),
                      ListTile(
                          title: Row(
                            children: const [
                              Text('Active'),
                              SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  "Turn on to let your friends know you're currently open for lynx",
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                          trailing: Switch(
                            value:
                                true, // You can change this to a variable to control the state
                            onChanged: (bool value) {
                              // Handle switch onChanged event
                            },
                            activeColor: Colors.green,
                          )),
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

class OptionsWidget extends StatelessWidget {
  const OptionsWidget({
    Key? key,
    required this.text,
    required this.icon,
    required this.onTap,
  }) : super(key: key);

  final String text;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(text),
      trailing: const Icon(Icons.arrow_forward),
      onTap: onTap,
    );
  }
}
