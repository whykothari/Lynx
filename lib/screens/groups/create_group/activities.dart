import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/group/group_bloc.dart' as group_bloc;
import 'package:lynx/widgets/widgets.dart';

class Activities extends StatefulWidget {
  const Activities({super.key});

  static const String routeName = '/activities';

  static Route route() {
    return MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) {
          return const Activities();
        });
  }

  @override
  State<Activities> createState() => _ActivitiesState();
}

class _ActivitiesState extends State<Activities> {
  var _club = false;
  var _comedyclub = false;
  var _lowkeybar = false;
  var _sportsbar = false;
  var _karaoke = false;
  var _shuffleboard = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFA89686),
        title: const Text(
          'ACTIVITIES',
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
            const Text("Select the activities you're looking to do",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w300)),
            // TODO: Make this a function that returns a list of checkboxes
            // instead of hardcoding each one.
            const SizedBox(height: 30),
            _buildDivider(),
            CheckboxListTile(
              title: const Text('Club'),
              value: _club,
              onChanged: (bool? value) {
                setState(() {
                  _club = value ?? false;
                });
                context.read<group_bloc.GroupBloc>().add(
                    group_bloc.ContinueCreateGroup(
                        group: (BlocProvider.of<group_bloc.GroupBloc>(context)
                                .state as group_bloc.CreateGroupLoaded)
                            .group
                            .copyWith(interests: ["Club"])));
              },
            ),
            _buildDivider(),
            CheckboxListTile(
              title: const Text('Comedy Club'),
              value: _comedyclub,
              onChanged: (bool? value) {
                setState(() {
                  _comedyclub = value ?? false;
                });
                context.read<group_bloc.GroupBloc>().add(
                    group_bloc.ContinueCreateGroup(
                        group: (BlocProvider.of<group_bloc.GroupBloc>(context)
                                .state as group_bloc.CreateGroupLoaded)
                            .group
                            .copyWith(interests: ["Comedy Club"])));
              },
            ),
            CheckboxListTile(
              title: const Text('Lowkey Bar'),
              value: _lowkeybar,
              onChanged: (bool? value) {
                setState(() {
                  _lowkeybar = value ?? false;
                });
                context.read<group_bloc.GroupBloc>().add(
                    group_bloc.ContinueCreateGroup(
                        group: (BlocProvider.of<group_bloc.GroupBloc>(context)
                                .state as group_bloc.CreateGroupLoaded)
                            .group
                            .copyWith(interests: ["Lowkey Bar"])));
              },
            ),
            _buildDivider(),
            CheckboxListTile(
              title: const Text('Sports Bar'),
              value: _sportsbar,
              onChanged: (bool? value) {
                setState(() {
                  _sportsbar = value ?? false;
                });
                context.read<group_bloc.GroupBloc>().add(
                    group_bloc.ContinueCreateGroup(
                        group: (BlocProvider.of<group_bloc.GroupBloc>(context)
                                .state as group_bloc.CreateGroupLoaded)
                            .group
                            .copyWith(interests: ["Sports Bar"])));
              },
            ),
            _buildDivider(),
            CheckboxListTile(
              title: const Text('Karaoke'),
              value: _karaoke,
              onChanged: (bool? value) {
                setState(() {
                  _karaoke = value ?? false;
                });
                context.read<group_bloc.GroupBloc>().add(
                    group_bloc.ContinueCreateGroup(
                        group: (BlocProvider.of<group_bloc.GroupBloc>(context)
                                .state as group_bloc.CreateGroupLoaded)
                            .group
                            .copyWith(interests: ["Karaoke"])));
              },
            ),
            _buildDivider(),
            CheckboxListTile(
              title: const Text('Shuffleboard'),
              value: _shuffleboard,
              onChanged: (bool? value) {
                setState(() {
                  _shuffleboard = value ?? false;
                });
                context.read<group_bloc.GroupBloc>().add(
                    group_bloc.ContinueCreateGroup(
                        group: (BlocProvider.of<group_bloc.GroupBloc>(context)
                                .state as group_bloc.CreateGroupLoaded)
                            .group
                            .copyWith(interests: ["Shuffleboard"])));
              },
            ),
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
