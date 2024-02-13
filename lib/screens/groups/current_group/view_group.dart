import 'package:flutter/material.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/models/models.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:lynx/utils/phone_utils.dart';

class ViewGroupScreen extends StatefulWidget {
  final GroupLoaded groupLoadedState;
  const ViewGroupScreen({super.key, required this.groupLoadedState});

  @override
  State<ViewGroupScreen> createState() => _ViewGroupScreenState();
}

class _ViewGroupScreenState extends State<ViewGroupScreen> {
  late Group group = widget.groupLoadedState.group;
  final int maxTags = 5;
  late TextEditingController locationTagController;
  late TextEditingController cityTagController;
  late TextEditingController memberTagController;

  @override
  void initState() {
    super.initState();
    locationTagController = TextEditingController();
    cityTagController = TextEditingController();
    memberTagController = TextEditingController();
  }

  @override
  dispose() {
    locationTagController.dispose();
    cityTagController.dispose();
    memberTagController.dispose();
    super.dispose();
  }

  Widget _buildGroupImage() {
    var members = group.members;
    return Stack(
      children: members.length == 1
          ? [
              CircleAvatar(
                radius: 80,
                backgroundColor: const Color(0xFFD7CCB5),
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
                  radius: 80,
                  backgroundColor: const Color(0xFFD7CCB5),
                  backgroundImage: NetworkImage((members[0]['profilePicture']
                              as String)
                          .isEmpty
                      ? 'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA..'
                      : members[0]['profilePicture']),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: const Color(0xFFD7CCB5),
                  backgroundImage: NetworkImage((members[1]['profilePicture']
                              as String)
                          .isEmpty
                      ? 'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA..'
                      : members[1]['profilePicture']),
                ),
              )
            ],
    );
  }

  void _editCity() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit City'),
          content: TextField(
            controller: cityTagController,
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
              child: const Text('Save'),
              onPressed: () {
                context.read<GroupBloc>().add(UpdateGroup(
                    group: group.copyWith(location: cityTagController.text)));
                cityTagController.clear();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildCityChipWidget() {
    return Card(
      // color: const Color(0xFFD7CCB5),
      elevation: 0,
      margin: const EdgeInsets.symmetric(
        vertical: 8.0,
        horizontal: 0,
      ),
      child: Container(
        color: Colors.black,
        // padding: const EdgeInsetsDirectional.fromSTEB(0, 5, 0, 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("City:",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(width: 30),
            Text('${group.location}',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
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
                context.read<GroupBloc>().add(
                      UpdateGroup(
                        group: group.copyWith(
                          places: [
                            ...group.places!.where((element) => element != tag)
                          ],
                        ),
                      ),
                    );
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
        backgroundColor: const Color(0xFFD7CCB5),
        padding: const EdgeInsetsDirectional.all(5),
        elevation: 1.0,
      ),
    );
  }

  void _addNewLocation() {
    if (group.places!.isNotEmpty && group.places!.length == maxTags) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You have reached the maximum number of places.'),
        ),
      );
      return;
    }
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add New Location'),
          content: TextField(
            controller: locationTagController,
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
                context.read<GroupBloc>().add(
                      UpdateGroup(
                        group: group.copyWith(
                          places: group.places != null
                              ? group.places! + [locationTagController.text]
                              : [locationTagController.text],
                        ),
                      ),
                    );
                locationTagController.clear();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildTonightsPlanChipWidget(BuildContext context) {
    var chipsData = group.places!;
    return Card(
      // color: const Color(0X0FFEEEEE),
      elevation: 0,
      color: Colors.black,
      margin: const EdgeInsets.symmetric(
        vertical: 6.0,
        horizontal: 0,
      ),
      child: Row(
        children: [
          const Text('Tonights Plan: ',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          Expanded(
            child: Center(
              child: Wrap(
                  spacing: 6.0, // Gap between adjacent chips
                  alignment: WrapAlignment.center, // Center align the chips
                  children: [
                    ...chipsData
                        .map((chipText) => _buildLocationChip(chipText)),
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
    );
  }

  Widget _buildMemberChip(String tag) {
    return Chip(
      label: Text(tag),
      backgroundColor: const Color(0xFFD7CCB5),
      padding: const EdgeInsetsDirectional.all(5),
      elevation: 1.0,
    );
  }

  void _addNewMember() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add New Member'),
          content: TextField(
            controller: memberTagController,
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
                context.read<GroupBloc>().add(AddUserByPhone(
                    inviter: context.read<AuthBloc>().state.user!,
                    group: widget.groupLoadedState.group,
                    phoneNumber:
                        PhoneUtils.formatPhoneNumber(memberTagController.text),
                    scaffoldMessenger: ScaffoldMessenger.of(context)));
                memberTagController.clear();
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
      color: Colors.black,
      elevation: 0,
      margin: const EdgeInsets.symmetric(
        vertical: 6.0,
        horizontal: 0,
      ),
      child: Container(
        padding: const EdgeInsetsDirectional.all(10),
        child: Row(
          children: [
            const Text('Group Members: ',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            Expanded(
              child: Center(
                child: Wrap(
                  spacing: 6.0, // Gap between adjacent chips
                  alignment: WrapAlignment.start,
                  children: [
                    ...group.members
                        .map((tag) => _buildMemberChip(tag['name'])),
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
    group = widget.groupLoadedState.group;
    // final screenHeight = MediaQuery.of(context).size.height;
    // final screenWidth = 100.w;
    // final textSize = MediaQuery.of(context).size.height;
    final margin = 2.h;
    return Container(
      color: Colors.black,
      child: SingleChildScrollView(
          padding:
              EdgeInsetsDirectional.symmetric(horizontal: 10.w, vertical: 2.h),
          child: Column(
            children: <Widget>[
              SizedBox(height: margin),
              _buildGroupImage(),
              SizedBox(height: margin),
              Text(
                group.name,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: margin),
              // _buildDivider(),
              _buildCityChipWidget(),
              _buildDivider(),
              _buildTonightsPlanChipWidget(context),
              _buildDivider(),
              _buildMembersChipWidget(),
              SizedBox(height: 4.h),
              Button(
                buttonLabel: "Delete Group",
                selectHandler: () {
                  context.read<GroupBloc>().add(const DeleteGroup());
                },
              ),
            ],
          )),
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
