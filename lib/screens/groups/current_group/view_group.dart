import 'package:flutter/material.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/group/group_repo_factory.dart';
import 'package:lynx/widgets/widgets.dart';

class ViewGroupScreen extends StatefulWidget {
  final GroupLoaded groupLoadedState;
  const ViewGroupScreen({super.key, required this.groupLoadedState});

  @override
  State<ViewGroupScreen> createState() => _ViewGroupScreenState();
}

class _ViewGroupScreenState extends State<ViewGroupScreen> {
  Group? group;
  final int maxTags = 5;

  @override
  void initState() {
    super.initState();
    group = widget.groupLoadedState.group;
  }

  void confirmDelete(String tag) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Delete'),
          content: const Text('Are you sure you want to delete this tag?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Delete'),
              onPressed: () {
                group!.places!.remove(tag);
                RepositoryProvider.of<GroupRepository>(context)
                    .removePlaceFromGroup(widget.groupLoadedState.group, tag);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildLocationChip(String tag) {
    return GestureDetector(
      onTap: () => confirmDelete(tag),
      child: Chip(
        label: Text(tag),
        backgroundColor: const Color(0xFFA89686),
        padding: const EdgeInsetsDirectional.all(5),
        elevation: 1.0,
      ),
    );
  }

  Widget _buildMemberChip(String tag) {
    return Chip(
      label: Text(tag),
      backgroundColor: const Color(0xFFA89686),
      padding: const EdgeInsetsDirectional.all(5),
      elevation: 1.0,
    );
  }

  Widget _buildGroupImage() {
    var members = group!.members!;
    return Stack(
        children: members.length == 1
            ? [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: const Color(0xFFA89686),
                  backgroundImage: NetworkImage((members[0]['profilePicture']
                              as String)
                          .isEmpty
                      ? 'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA..'
                      : members[0]['profilePicture']),
                ),
              ]
            : [
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: const Color(0xFFA89686),
                    backgroundImage: NetworkImage((members[0]['profilePicture']
                                as String)
                            .isEmpty
                        ? 'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA..'
                        : members[0]['profilePicture']),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  child: CircleAvatar(
                    radius: 25,
                    backgroundColor: const Color(0xFFA89686),
                    backgroundImage: NetworkImage((members[0]['profilePicture']
                                as String)
                            .isEmpty
                        ? 'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA..'
                        : members[0]['profilePicture']),
                  ),
                )
              ]);
  }

  void _addNewLocation() {
    if (group!.places!.isNotEmpty && group!.places!.length == maxTags) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You have reached the maximum number of places.'),
        ),
      );
      return;
    }
    final TextEditingController tagController = TextEditingController();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add New Location'),
          content: TextField(
            controller: tagController,
            decoration: const InputDecoration(
              hintText: 'Enter Location',
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Add'),
              onPressed: () {
                group!.places!.add(tagController.text);
                RepositoryProvider.of<GroupRepository>(context).addPlaceToGroup(
                    widget.groupLoadedState.group, tagController.text);
                tagController.clear();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildTonightsPlanChipWidget(BuildContext context) {
    var chipsData = group!.places!;
    return Card(
      color: const Color(0XFFEEEEE),
      elevation: 0,
      margin: const EdgeInsets.symmetric(
        vertical: 6.0,
        horizontal: 0,
      ),
      child: Container(
        padding: const EdgeInsetsDirectional.all(10),
      child: Row(
        children: [
          const Text('Tonights Plan: ', style: TextStyle(fontSize: 18)),
          Expanded(
            child: Center(
              child: Wrap(
                  spacing: 6.0, // Gap between adjacent chips
                  alignment: WrapAlignment.center, // Center align the chips
                  children: [
                    ...chipsData
                        .map((chipText) => _buildLocationChip(chipText))
                        .toList(),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: _addNewLocation,
                      tooltip: 'Add New Item',
                    ),
                  ]),
            ),
          ),
        ],
      ),
   ));
  }

  void _editCity() {
    final TextEditingController tagController = TextEditingController();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit City'),
          content: TextField(
            controller: tagController,
            decoration: const InputDecoration(
              hintText: 'Enter City',
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Edit'),
              onPressed: () {
                BlocProvider.of<GroupBloc>(context).add(UpdateGroup(
                    group: group!.copyWith(location: tagController.text)));
                setState(() {
                  group = group!.copyWith(location: tagController.text);
                });
                tagController.clear();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

/* Widget _buildGroupNameWidget() {
 return TextFormField(
    style: TextStyle(fontSize: 24),
    decoration: const InputDecoration(
    contentPadding: EdgeInsets.fromLTRB(20, 0, 20, 0),
    labelStyle: TextStyle(fontSize: 18),
    border: UnderlineInputBorder(),
    labelText: 'Group Name',
  ),
);
} */

  Widget _buildCityChipWidget() {
    return Card(
      color: const Color(0XFFEEEEE),
      elevation: 0,
      margin: const EdgeInsets.symmetric(
        vertical: 8.0,
        horizontal: 0,
      ),
      child: Container(
        padding: const EdgeInsetsDirectional.all(20),
        child: Row(
          children: [
            const Text("City:", style: TextStyle(fontSize: 20)),
            const SizedBox(width: 30),
            Text('${group!.location}', style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 30),
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: _editCity,
              tooltip: 'Edit City',
            ),
          ],
        ),
      ),
    );
  }

  void _addNewMember() {
    final TextEditingController tagController = TextEditingController();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add New Member'),
          content: TextField(
            controller: tagController,
            decoration: const InputDecoration(
              hintText: 'Enter Number',
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Add'),
              onPressed: () {
                BlocProvider.of<GroupBloc>(context).add(AddUserByPhone(
                    inviter: BlocProvider.of<AuthBloc>(context).state.user!,
                    group: widget.groupLoadedState.group,
                    phoneNumber: tagController.text,
                    scaffoldMessenger: ScaffoldMessenger.of(context)));
                tagController.clear();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildMembersChipWidget() {
    return Card(
      color: const Color(0XFFEEEEE),
      elevation: 0,
      margin: const EdgeInsets.symmetric(
        vertical: 6.0,
        horizontal: 0,
      ),
      child: Container(
        padding: const EdgeInsetsDirectional.all(10),
        child: Row(
          children: [
            const Text('Group Members: ', style: TextStyle(fontSize: 18)),
            Expanded(
              child: Center(
                child: Wrap(
                  spacing: 6.0, // Gap between adjacent chips
                  alignment: WrapAlignment.start,
                  children: [
                    ...group!.members!
                        .map((tag) => _buildMemberChip(tag['name']))
                        .toList(),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: _addNewMember,
                      tooltip: 'Add New Item',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    // final textSize = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;
    return SingleChildScrollView(
        padding: EdgeInsetsDirectional.all(screenWidth / 20),
        child: Column(
          children: <Widget>[
            SizedBox(height: margin),
            _buildGroupImage(),
            SizedBox(height: margin),
            Text(
              group!.name,
              style: const TextStyle(fontSize: 24),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: margin),
            _buildDivider(),
            _buildCityChipWidget(),
            _buildDivider(),
            _buildTonightsPlanChipWidget(context),
            _buildDivider(),
            _buildMembersChipWidget(),
            SizedBox(height: margin),
            const SizedBox(height: 25),
            Button(() {
              BlocProvider.of<GroupBloc>(context).add(DeleteGroup(
                  group: ((BlocProvider.of<GroupBloc>(context)).state
                          as GroupLoaded)
                      .group));
            }, "Delete Group"),
          ],
        ));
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

  @override
  void dispose() {
    super.dispose();
  }
}
