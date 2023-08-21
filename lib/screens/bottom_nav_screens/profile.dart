import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:lynx/blocs/profile/profile_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/screens/profile/settings.dart';
import 'package:lynx/screens/profile/show_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static Widget profileScreen() {
    return ProfileScreen();
  }

  // static Route route() => MaterialPageRoute(
  //       settings: const RouteSettings(name: routeName),
  //       builder: (context) {
  //         print(BlocProvider.of<AuthCubit>(context).state);
  //         return const ProfileScreen();
  //       },
  //     );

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
    ShowProfileWidget(changeOption: _onOptionSelected),
    SettingsScreen(changeOption: _onOptionSelected),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(child: tabs[_selectedIndex]);
  }
}

class OptionsWidgetList extends StatefulWidget {
  final Function changeOption;
  const OptionsWidgetList({Key? key, required this.changeOption})
      : super(key: key);

  @override
  State<OptionsWidgetList> createState() => _OptionsWidgetListState();
}

class _OptionsWidgetListState extends State<OptionsWidgetList> {
  bool _activeStatus = false;
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final margin = MediaQuery.of(context).size.height / 50;

    return DefaultTabController(
      length: 2,
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              automaticallyImplyLeading: false,
              title: (state is ProfileLoaded)
                  ? Text(
                      state.user.name,
                      style: const TextStyle(
                        fontSize: 38.29,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    )
                  : const SizedBox.shrink(),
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
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.network(
                                  state.user.profilePicture!.isEmpty
                                      ? "http://www.gravatar.com/avatar/?d=identicon"
                                      : state.user.profilePicture!,
                                  width: double.infinity,
                                  height: screenHeight / 1.5,
                                  fit: BoxFit.cover,
                                ),
                                const SizedBox(height: 16),
                              ],
                            ),
                          ),
                        ),
                        ListTile(
                          title: Text('View Profile'),
                          trailing: Icon(Icons.arrow_forward),
                          onTap: () {
                            widget.changeOption(1);
                          },
                        ),
                        ListTile(
                          title: Text('Settings'),
                          trailing: Icon(Icons.arrow_forward),
                          onTap: () {
                            widget.changeOption(2);
                          },
                        ),
                        SwitchListTile(
                          value: _activeStatus,
                          onChanged: (bool? newValue) {
                            setState(() {
                              _activeStatus = newValue ?? false;
                            }); // Handle switch onChanged event
                          },
                          activeColor: Colors.green,
                          title: const Text("Active"),
                          subtitle: const Text(
                              "Tap here to let your friends know you're ready for Lynx",
                              style: TextStyle(fontSize: 11)),
                        ),
                      ],
                    );
                  } else {
                    return const Center(child: Text("Something went wrong"));
                  }
                },
              ),
            ),
          );
        },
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
