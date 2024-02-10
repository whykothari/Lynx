import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/blocs/group/group_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
// import 'package:lynx/models/models.dart';
import 'package:lynx/screens/auth/login/splash_screen.dart';

class SettingsScreen extends StatelessWidget {
  final Function changeOption;
  const SettingsScreen({super.key, required this.changeOption});

  @override
  Widget build(BuildContext context) {
    // bool accept = false;
    // bool reject = false;
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => changeOption(0),
        ),
        backgroundColor: const Color(0xFFD7CCB5),
        title: const Text(
          'Settings',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Text("ACCOUNT", style: Theme.of(context).textTheme.titleLarge!),
            // const SizedBox(height: 10.0),
            // Card(
            //   elevation: 0.5,
            //   margin: const EdgeInsets.symmetric(
            //     vertical: 4.0,
            //     horizontal: 0,
            //   ),
            //   child: Column(
            //     children: <Widget>[
            //       ListTile(
            //         leading: const Icon(Icons.phone),
            //         title: const Text("user_phonenumber"),
            //         onTap: () {},
            //       ),
            //       _buildDivider(),
            //       ListTile(
            //         leading: const Icon(Icons.email),
            //         title: const Text("user_email"),
            //         onTap: () {},
            //       ),
            //       _buildDivider(),
            //       SwitchListTile(
            //         activeColor: Colors.black,
            //         value: false,
            //         title: const Text("Pause Account"),
            //         onChanged: (val) {},
            //       ),
            //     ],
            //   ),
            // ),
            // const SizedBox(height: 20.0),
            // Text("NOTIFICATIONS",
            //     style: Theme.of(context).textTheme.titleLarge!),
            // Card(
            //   margin: const EdgeInsets.symmetric(
            //     vertical: 8.0,
            //     horizontal: 0,
            //   ),
            //   child: Column(
            //     children: <Widget>[
            //       SwitchListTile(
            //         activeColor: Colors.black,
            //         value: true,
            //         title: const Text("Received Ping Request"),
            //         onChanged: (val) {},
            //       ),
            //       _buildDivider(),
            //       SwitchListTile(
            //         activeColor: Colors.black,
            //         value: false,
            //         title: const Text("Received Group Invite"),
            //         onChanged: (val) {},
            //       ),
            //       // _buildDivider(),
            //       // SwitchListTile(
            //       //   activeColor: Colors.black,
            //       //   value: true,
            //       //   title: const Text("Received Friend Request"),
            //       //   onChanged: (val) {},
            //       // ),
            //     ],
            //   ),
            // ),
            // // Card(
            // //   margin: const EdgeInsets.symmetric(
            // //     vertical: 8.0,
            // //     horizontal: 0,
            // //   ),
            // //   child: ListTile(
            // //     leading: const Icon(Icons.privacy_tip_outlined),
            // //     title: const Text("Privacy Policy"),
            // //     onTap: () {},
            // //   ),
            // // ),
            const SizedBox(height: 12.0),
            Card(
              color: Colors.grey.shade200,
              shadowColor: Colors.black26,
              margin: const EdgeInsets.symmetric(
                vertical: 12.0,
                horizontal: 0,
              ),
              child: ListTile(
                leading: const Icon(Icons.exit_to_app),
                title: const Text("Logout",
                    style: TextStyle(color: Colors.black, fontSize: 18.0)),
                onTap: () {
                  context.read<GroupBloc>().add(const SignOutGroup());
                  context.read<AuthCubit>().signOut().then((ctx) =>
                      Navigator.of(context).pushNamedAndRemoveUntil(
                          SplashScreen.routeName,
                          (Route<dynamic> route) => false));
                },
              ),
            ),
            Card(
              color: Colors.grey.shade200,
              shadowColor: Colors.black26,
              margin: const EdgeInsets.symmetric(
                vertical: 12.0,
                horizontal: 0,
              ),
              child: ListTile(
                leading: const Icon(Icons.delete_outline),
                title: const Text("Delete Account",
                    style: TextStyle(color: Colors.black, fontSize: 18.0)),
                onTap: () {
                  context.read<GroupBloc>().add(const DeleteGroup());
                  context.read<AuthCubit>().deleteAccount().then((ctx) =>
                      Navigator.of(context).pushNamedAndRemoveUntil(
                          SplashScreen.routeName,
                          (Route<dynamic> route) => false));
                  // context.read<GroupBloc>().add(const SignOutGroup());
                  // context.read<AuthCubit>().signOut().then((ctx) =>
                  //     Navigator.of(context).pushNamedAndRemoveUntil(
                  //         SplashScreen.routeName,
                  //         (Route<dynamic> route) => false));
                },
              ),
            ),
            const SizedBox(height: 60.0),
          ],
        ),
      ),
    );
  }

  // Container _buildDivider() {
  //   return Container(
  //     margin: const EdgeInsets.symmetric(
  //       horizontal: 8.0,
  //     ),
  //     width: double.infinity,
  //     height: 1.0,
  //     color: Colors.grey.shade300,
  //   );
  // }
}
























/* class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
      
        
      @override
  State<SettingsScreen> createState() => 
  _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Widget build(BuildContext context) {
    bool accept = false;
    bool reject = false;
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Color(0xFFA89686),
        title: const Text(
          'Settings',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              "ACCOUNT",
              style: Theme.of(context)
              .textTheme
              .titleLarge!
            ),
            const SizedBox(height: 10.0),
            Card(
              elevation: 0.5,
              margin: const EdgeInsets.symmetric(
                vertical: 4.0,
                horizontal: 0,
              ),
              child: Column(
                children: <Widget>[
                  ListTile(
                    leading: const Icon(Icons.phone),
                    title: Text("user_phonenumber"),
                    onTap: () {},
                  ),
                  _buildDivider(),
                  ListTile(
                    leading: const Icon(Icons.email),
                    title: Text("user_email"),
                    onTap: () {},
                  ),
                  _buildDivider(),
                  SwitchListTile(
                    activeColor: Colors.black,
                    value: false,
                    title: const Text("Pause Account"),
                    onChanged: (val) {{ setState(() {
                  reject = !reject;
                });
              };},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20.0),
            Text(
              "NOTIFICATIONS",
              style: Theme.of(context)
              .textTheme
              .titleLarge!
            ),
            Card(
              margin: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 0,
              ),
              child: Column(
                children: <Widget>[
                  SwitchListTile(
                    activeColor: Colors.black,
                    value: true,
                    title: const Text("Received Ping Request"),
                    onChanged: (val) {},
                  ),
                  _buildDivider(),
                  SwitchListTile(
                    activeColor: Colors.black,
                    value: false,
                    title: Text("Received Group Invite"),
                    onChanged: (val) {},
                  ),
                  _buildDivider(),
                  SwitchListTile(
                    activeColor: Colors.black,
                    value: true,
                    title: const Text("Received Friend Request"),
                    onChanged: (val) {},
                  ),
                ],
              ),
            ),
            
            Card(
              margin: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 0,
              ),
              child: ListTile(
                leading: const Icon(Icons.privacy_tip_outlined),
                title: const Text("Privacy Policy"),
                onTap: () {},
              ),
            ),
            Card(
              margin: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 0,
              ),
              child: ListTile(
                leading: const Icon(Icons.exit_to_app),
                title: const Text("Logout"),
                onTap: () {},
              ),
            ),
            Card(
              margin: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 0,
              ),
              child: ListTile(
                leading: const Icon(Icons.delete_outline),
                title: const Text("Delete Account"),
                onTap: () {},
              ),
            ),
            const SizedBox(height: 60.0),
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
 */
