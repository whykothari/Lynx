import 'package:flutter/material.dart';
import 'package:lynx/screens/profile/settings.dart';
import 'package:lynx/screens/profile/show_profile.dart';

import '../profile/widgets/options_list_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static Widget profileScreen() {
    return const ProfileScreen();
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
