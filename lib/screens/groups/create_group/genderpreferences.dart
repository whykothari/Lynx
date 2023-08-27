import 'package:flutter/material.dart';
import 'package:lynx/widgets/widgets.dart';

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
  var _men = false;
  var _women = false;
  var _nonbinary = false;
  var _everyone = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFA89686),
        title: const Text(
          'GENDER PREFERENCES',
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Text("Select who you're open to link with",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w300)),
            const SizedBox(height: 30),
            _buildDivider(),
            CheckboxListTile(
              title: const Text('Men'),
              value: _men,
              onChanged: (bool? value) {
                setState(() {
                  _men = value ?? false;
                });
              },
            ),
            _buildDivider(),
            CheckboxListTile(
              title: const Text('Women'),
              value: _women,
              onChanged: (bool? value) {
                setState(() {
                  _women = value ?? false;
                });
              },
            ),
            _buildDivider(),
            CheckboxListTile(
              title: const Text('Nonbinary people'),
              value: _nonbinary,
              onChanged: (bool? value) {
                setState(() {
                  _nonbinary = value ?? false;
                });
              },
            ),
            _buildDivider(),
            CheckboxListTile(
              title: const Text('Everyone'),
              value: _everyone,
              onChanged: (bool? value) {
                setState(() {
                  _men = value ?? false;
                  _women = value ?? false;
                  _nonbinary = value ?? false;
                  _everyone = value ?? false;
                });
              },
            ),
            _buildDivider(),
            const SizedBox(height: 30),
            Button(() {
              Navigator.of(context).pop();
            }, "Done"),
          ],
        ),
      ),
    );
  }

  Container _buildDivider() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 8.0,
      ),
      width: double.infinity,
      height: 1.0,
      color: Colors.grey.shade300,
    );
  }
}
