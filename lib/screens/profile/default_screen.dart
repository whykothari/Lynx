import ‘package:flutter/material.dart’;
import ‘package:flutter_bloc/flutter_bloc.dart’;
import ‘package:lynx/cubits/auth/auth_cubit.dart’;
import ‘package:lynx/screens/home/profile.dart’;
import ‘package:lynx/screens/profile/settings.dart’;
import ‘package:lynx/widgets/widgets.dart’;
import ‘../../blocs/blocs.dart’;


class DefaultProfile extends StatefulWidget {
  const DefaultProfile({super.key});
  @override
  State<DefaultProfile> createState() => _DefaultProfileState();
}
class _DefaultProfileState extends State<DefaultProfile> {
  int _selectedIndex = 0;
  static const List<Widget> tabs = <Widget>[
    DefaultScreen()
    ProfileScreen(),
    SettingsScreen(),
  ];
  void _onItemTapped(int index) {
    // Called when screen button tapped with index of screen in tabs list
    setState(() {
      _selectedIndex = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return tabs[_selectedIndex];
  }
}