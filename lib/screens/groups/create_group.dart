import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart' as models;
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/widgets/widgets.dart';
// import 'create_group/plantonight.dart';
// import 'create_group/groupmembers.dart';
// import 'create_group/city.dart';

class CreateGroup extends StatefulWidget {
  const CreateGroup({super.key});

  static const String routeName = '/createGroup';

  @override
  State<CreateGroup> createState() => _CreateGroupState();
}

class _CreateGroupState extends State<CreateGroup> {
  RegisterGroupLoaded? groupLoadedState;
  Group? group;
  final int maxTags = 5;

  @override
  void initState() {
    super.initState();
    if (BlocProvider.of<RegisterGroupBloc>(context).state
        is RegisterGroupLoaded) {
      groupLoadedState =
          context.read<RegisterGroupBloc>().state as RegisterGroupLoaded;
      group = groupLoadedState!.group;
    } else {
      group = null;
    }
  }

  void confirmDelete(String tag) {
    if (group == null) {
      return;
    }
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
                context
                    .read<GroupRepository>()
                    .removePlaceFromGroup(groupLoadedState!.group, tag);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildLocationChip(String tag) {
    if (group == null) {
      return Container();
    }
    return GestureDetector(
      onTap: () => confirmDelete(tag),
      child: Chip(
        label: Text(tag),
        backgroundColor: const Color(0xFFA89686),
        padding: const EdgeInsetsDirectional.all(15),
        elevation: 1.0,
      ),
    );
  }

  Widget _buildMemberChip(String tag) {
    if (group == null) {
      return Container();
    }
    return Chip(
      label: Text(tag),
      backgroundColor: const Color(0xFFA89686),
      padding: const EdgeInsetsDirectional.all(5),
      elevation: 1.0,
    );
  }

  void _addNewLocation() {
    if (group == null) {
      return;
    }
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
                context.read<GroupRepository>().addPlaceToGroup(
                    groupLoadedState!.group, tagController.text);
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
    if (group == null) {
      return Container();
    }
    var chipsData = group!.places!;
    return Card(
      color: const Color(0XFFEEEEE),
      elevation: 0,
      margin: const EdgeInsets.symmetric(
        vertical: 8.0,
        horizontal: 0,
      ),
      child: Row(
        children: [
          const Text('Tonights Plan: ', style: TextStyle(fontSize: 18)),
          Expanded(
            child: Center(
              child: Wrap(
                  spacing: 10.0, // Gap between adjacent chips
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
    );
  }

  void _editCity() {
    if (group == null) {
      return;
    }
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
                context.read<RegisterGroupBloc>().add(ContinueGroupRegistration(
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

  Widget _buildCityChipWidget() {
    if (group == null) {
      return Container();
    }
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
    if (group == null) {
      return;
    }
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
                context.read<RegisterGroupBloc>().add(AddToNewGroupByPhone(
                    group: groupLoadedState!.group,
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
    if (group == null) {
      return Container();
    }
    return Card(
      color: const Color(0XFFEEEEE),
      elevation: 0,
      margin: const EdgeInsets.symmetric(
        vertical: 8.0,
        horizontal: 0,
      ),
      child: Container(
        padding: const EdgeInsetsDirectional.all(10),
        child: Row(
          children: [
            const Text('Group Members: ', style: TextStyle(fontSize: 18)),
            Center(
              child: Wrap(
                spacing: 4.0, // Gap between adjacent chips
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
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    print("Create Group Screen");
    print(BlocProvider.of<RegisterGroupBloc>(context).state);
    if (BlocProvider.of<RegisterGroupBloc>(context).state
        is RegisterGroupLoading) {
      final user = BlocProvider.of<AuthBloc>(context).state.user;
      if (user != null) {
        setState(() {
          group = models.Group.empty.copyWith(members: [user.userCard()]);
        });
        context
            .read<RegisterGroupBloc>()
            .add(StartGroupRegistration(group: group!));
      }
    } else {
      return const Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFFA89686),
        title: const Text(
          'CREATE A GROUP',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: const Color(0xFFA89686),
              backgroundImage: NetworkImage(((BlocProvider.of<ProfileBloc>(
                                  context)
                              .state as ProfileLoaded)
                          .user
                          .profilePicture as String)
                      .isEmpty
                  ? 'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA..'
                  : (BlocProvider.of<ProfileBloc>(context).state
                          as ProfileLoaded)
                      .user
                      .profilePicture as String),
            ),
            const SizedBox(height: 30),
            TextFormField(
              style: const TextStyle(fontSize: 24),
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                labelStyle: TextStyle(fontSize: 18),
                border: UnderlineInputBorder(),
                labelText: 'Group Name',
              ),
            ),
            _buildDivider(),
            _buildCityChipWidget(),
            _buildDivider(),
            _buildTonightsPlanChipWidget(context),
            _buildDivider(),
            _buildMembersChipWidget(),
            const SizedBox(height: 30),
            Button(() {
              print("CREATING GROUP!");
              context.read<RegisterGroupBloc>().add(CreateNewGroup(
                  group: (context.read<RegisterGroupBloc>().state
                          as RegisterGroupLoaded)
                      .group));
            }, "Create"),
          ],
        ),
      ),
    );
  }
  //   return Scaffold(
  //     appBar: AppBar(
  //       title: const Text('CREATE A GROUP'),
  //       centerTitle: true,
  //     ),
  //     body: const SingleChildScrollView(
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           ListTile(
  //             title: Text('What are you looking to do?'),
  //             trailing: Icon(Icons.arrow_forward_ios),
  //           ),
  //           Divider(),
  //           ListTile(
  //             title: Text('Locations of Interest'),
  //             subtitle: Text('Downtown Social, Little Sister'),
  //             trailing: Icon(Icons.arrow_forward_ios),
  //           ),
  //           Divider(),
  //           ListTile(
  //             title: Text('Neighborhood'),
  //             subtitle: Text('Lower East Side'),
  //             trailing: Icon(Icons.arrow_forward_ios),
  //           ),
  //           Divider(),
  //           ListTile(
  //             title: Text('Group Name'),
  //             subtitle: Text('Downtown Bar Hopping'),
  //             trailing: Icon(Icons.arrow_forward_ios),
  //           ),
  //           Divider(),
  //           ListTile(
  //             title: Text('Gender Preferences'),
  //             subtitle: Text('Everyone'),
  //             trailing: Icon(Icons.arrow_forward_ios),
  //           ),
  //           Divider(),
  //           Padding(
  //             padding: EdgeInsets.all(16.0),
  //             child: Text(
  //               'Invite friends',
  //               style: TextStyle(fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //           Padding(
  //             padding: EdgeInsets.symmetric(horizontal: 16.0),
  //             child: TextField(
  //               decoration: InputDecoration(
  //                 border: OutlineInputBorder(),
  //                 labelText: 'Search for friends',
  //                 suffixIcon: Icon(Icons.search),
  //               ),
  //             ),
  //           ),
  //           Padding(
  //             padding: EdgeInsets.all(16.0),
  //             child: Text(
  //               'Invited Group Members',
  //               style: TextStyle(fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //           InvitedMember(name: 'Adam'),
  //           InvitedMember(name: 'Amy'),
  //           InvitedMember(name: 'Christine'),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Container _buildDivider() {
    if (group == null) {
      return Container();
    }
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

// class InvitedMember extends StatelessWidget {
//   final String name;

//   const InvitedMember({super.key, required this.name});

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       title: Text(name),
//       trailing: IconButton(
//         icon: const Icon(Icons.close),
//         onPressed: () {
//           // Handle member removal
//         },
//       ),
//     );
//   }
// }
