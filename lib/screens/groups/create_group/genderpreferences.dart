import 'package:flutter/material.dart';

class GenderPreferences extends StatefulWidget {
  const GenderPreferences({super.key});

  static const String routeName = '/genderpreferences';

  static Route route() {
    return MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) {
          return const GenderPreferences();
        });
  }

  @override
  State<GenderPreferences> createState() => _GenderPreferencesState();
}

class _GenderPreferencesState extends State<GenderPreferences> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Gender Preferences',
          style: TextStyle(
            color: Colors.black,
          ),
        ),
        backgroundColor: const Color(0x00000000),
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: ListView(
          children: [
            CheckboxListTile(
              tileColor: Colors.white,
              title: const Text('Men'),
              value: true,
              onChanged: (bool? value) {},
            ),
            CheckboxListTile(
              title: const Text('Women'),
              value: true,
              onChanged: (bool? value) {},
            ),
            CheckboxListTile(
              title: const Text('Nonbinary people'),
              value: true,
              onChanged: (bool? value) {},
            ),
            CheckboxListTile(
              title: const Text('Everyone'),
              value: true,
              onChanged: (bool? value) {},
            ),
          ],
        ),
      ),
    );
  }
}
