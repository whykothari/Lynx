import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/blocs/register_group/register_group_bloc.dart';
import 'package:lynx/models/models.dart' as models;
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CreateGroup extends StatefulWidget {
  const CreateGroup({super.key});

  static const String routeName = '/createGroup';

  @override
  State<CreateGroup> createState() => _CreateGroupState();
}

class _CreateGroupState extends State<CreateGroup> {
  late TextEditingController cityTagController;
  late TextEditingController locationTagController;
  late TextEditingController memberTagController;
  final FocusNode focusNode = FocusNode();
  final int maxTags = 5;

  @override
  void initState() {
    super.initState();
    cityTagController = TextEditingController();
    locationTagController = TextEditingController();
    memberTagController = TextEditingController();
    // if (BlocProvider.of<RegisterGroupBloc>(context).state
    //     is RegisterGroupLoaded) {
    // groupLoadedState =
    //     context.read<RegisterGroupBloc>().state as RegisterGroupLoaded;
    // group = groupLoadedState!.group;
    // } else {
    //   context.read<RegisterGroupBloc>().add(const StartGroupRegistration());
    // }
  }

  @override
  void dispose() {
    cityTagController.dispose();
    locationTagController.dispose();
    memberTagController.dispose();
    super.dispose();
  }

  void _editCity(BuildContext parentContext, Group group) {
    showCupertinoDialog(
      context: parentContext,
      builder: (BuildContext dialogContext) {
        return BlocProvider.value(
          value: BlocProvider.of<RegisterGroupBloc>(parentContext),
          child: BlocBuilder<RegisterGroupBloc, RegisterGroupState>(
            builder: (context, state) {
              return CupertinoAlertDialog(
                title: const Text('Edit City'),
                content: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: CupertinoTextField(
                    placeholder: "Enter City",
                    controller: cityTagController,
                  ),
                ),
                actions: <Widget>[
                  TextButton(
                    child: const Text('Cancel'),
                    onPressed: () {
                      Navigator.of(dialogContext).pop();
                    },
                  ),
                  TextButton(
                    child: const Text('Save'),
                    onPressed: () {
                      context.read<RegisterGroupBloc>().add(
                          ContinueGroupRegistration(
                              group: group.copyWith(
                                  location: cityTagController.text)));
                      cityTagController.clear();
                      Navigator.of(dialogContext).pop();
                    },
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildCityWidget(BuildContext context, Group group) {
    return Card(
      // color: const Color(0X0FFEEEEE),
      elevation: 0,
      margin: const EdgeInsets.fromLTRB(10.0, 0.0, 0, 0.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const Text("City:", style: TextStyle(fontSize: 20)),
              SizedBox(width: 5.w),
              Text(
                  '${group.location != null && group.location!.isNotEmpty ? group.location : ""}',
                  style: const TextStyle(fontSize: 19)),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _editCity(context, group),
            tooltip: 'Edit City',
          ),
        ],
      ),
    );
  }

  void confirmDelete(Group group, String tag) {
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
                // group!.places!.remove(tag);
                context.read<RegisterGroupBloc>().add(
                      ContinueGroupRegistration(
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

  Widget _buildLocationChip(Group group, String tag) {
    return GestureDetector(
      onTap: () => confirmDelete(group, tag),
      child: Chip(
        label: Text(tag),
        backgroundColor: const Color(0xFFD7CCB5),
        padding: const EdgeInsetsDirectional.all(5),
        elevation: 1.0,
      ),
    );
  }

  void _addNewLocation(BuildContext parentContext, Group group) {
    if (group.places != null &&
        group.places!.isNotEmpty &&
        group.places!.length == maxTags) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You have reached the maximum number of places.'),
        ),
      );
      return;
    }
    showCupertinoDialog(
      context: parentContext,
      builder: (BuildContext dialogContext) {
        return BlocProvider.value(
          value: BlocProvider.of<RegisterGroupBloc>(parentContext),
          child: BlocBuilder<RegisterGroupBloc, RegisterGroupState>(
            builder: (context, state) {
              return CupertinoAlertDialog(
                title: const Text('Add New Location'),
                content: CupertinoTextField(
                  placeholder: 'Enter Location',
                  controller: locationTagController,
                ),
                actions: <Widget>[
                  TextButton(
                    child: const Text('Cancel'),
                    onPressed: () {
                      Navigator.of(dialogContext).pop();
                    },
                  ),
                  TextButton(
                    child: const Text('Add'),
                    onPressed: () {
                      context.read<RegisterGroupBloc>().add(
                            ContinueGroupRegistration(
                              group: group.copyWith(
                                places: group.places != null
                                    ? group.places! +
                                        [locationTagController.text]
                                    : [locationTagController.text],
                              ),
                            ),
                          );
                      locationTagController.clear();
                      Navigator.of(dialogContext).pop();
                    },
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildTonightsPlanChipWidget(BuildContext context, Group group) {
    var chipsData = group.places ?? [];
    return Card(
      // color: const Color(0X0FFEEEEE),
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
                      .map((chipText) => _buildLocationChip(group, chipText)),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () => _addNewLocation(context, group),
                    tooltip: 'Add New Item',
                  ),
                ],
              ),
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

  void _addNewMember(BuildContext parentContext, Group group) {
    showCupertinoDialog(
      context: parentContext,
      builder: (BuildContext dialogContext) {
        return BlocProvider.value(
          value: BlocProvider.of<RegisterGroupBloc>(parentContext),
          child: BlocBuilder<RegisterGroupBloc, RegisterGroupState>(
            builder: (context, state) {
              return CupertinoAlertDialog(
                title: const Text('Add New Member'),
                content: CupertinoTextField(
                  placeholder: 'Enter Phone Number',
                  controller: memberTagController,
                ),
                actions: <Widget>[
                  TextButton(
                    child: const Text('Cancel'),
                    onPressed: () {
                      Navigator.of(dialogContext).pop();
                    },
                  ),
                  TextButton(
                    child: const Text('Add'),
                    onPressed: () {
                      context.read<RegisterGroupBloc>().add(
                          AddToNewGroupByPhone(
                              group: group,
                              phoneNumber: memberTagController.text,
                              scaffoldMessenger:
                                  ScaffoldMessenger.of(parentContext)));
                      memberTagController.clear();
                      Navigator.of(dialogContext).pop();
                    },
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildMembersChipWidget(BuildContext context, Group group) {
    return Card(
      // color: const Color(0X0FFEEEEE),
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
                  ...group.members!.map((tag) => _buildMemberChip(tag['name'])),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () => _addNewMember(context, group),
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
    // print("Create Group Screen");
    // print(BlocProvider.of<RegisterGroupBloc>(context).state);
    // if (BlocProvider.of<RegisterGroupBloc>(context).state
    //     is RegisterGroupLoading) {
    //   final user = BlocProvider.of<AuthBloc>(context).state.user;
    //   if (user != null) {
    //     setState(() {
    //       group = models.Group.empty.copyWith(members: [user.userCard()]);
    //     });
    //     context
    //         .read<RegisterGroupBloc>()
    //         .add(StartGroupRegistration(group: group!));
    //   }
    // } else {
    //   return const Center(child: CircularProgressIndicator());
    // }
    return BlocProvider<RegisterGroupBloc>(
      create: (context) => RegisterGroupBloc(
        userRepository: context.read<UserRepository>(),
        groupRepository: context.read<GroupRepository>(),
      )..add(StartGroupRegistration(
          group: models.Group.empty.copyWith(
            members: [
              BlocProvider.of<AuthBloc>(context).state.user!.userCard()
            ],
          ),
        )),
      child: BlocConsumer<RegisterGroupBloc, RegisterGroupState>(
        listener: (context, state) {
          // if (state is GroupRegistered) {
          //   context.read<GroupBloc>().add(LoadGroup(
          //       user: BlocProvider.of<AuthBloc>(context).state.user!));
          // }
        },
        builder: (context, state) {
          if (state is RegisterGroupLoaded) {
            final Group group = state.group;
            return Scaffold(
              appBar: AppBar(
                automaticallyImplyLeading: false,
                backgroundColor: const Color(0xFFD7CCB5),
                title: const Text(
                  'CREATE A GROUP',
                ),
              ),
              body: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 30, 20, 15),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 100,
                      // backgroundColor: const Color(0xFFD7CCB5),
                      backgroundImage: NetworkImage(context
                              .read<AuthBloc>()
                              .state
                              .user
                              ?.profilePicture ??
                          'https://upload.wikimedia.org/wikipedia/commons/c/cd/Portrait_Placeholder_Square.png'),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20.0, 10, 20.0, 0),
                      child: Column(
                        children: [
                          TextFormField(
                            style: const TextStyle(fontSize: 20),
                            focusNode: focusNode,
                            onTapOutside: (event) => focusNode.unfocus(),
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.fromLTRB(15, 5, 5, 5),
                              labelStyle: TextStyle(fontSize: 20),
                              border: UnderlineInputBorder(),
                              labelText: 'Group Name',
                            ),
                          ),
                          // _buildDivider(),
                          _buildCityWidget(context, group),
                          _buildDivider(),
                          _buildTonightsPlanChipWidget(context, group),
                          _buildDivider(),
                          _buildMembersChipWidget(context, group),
                        ],
                      ),
                    ),
                    Button(() {
                      print("CREATING GROUP!");
                      context.read<RegisterGroupBloc>().add(CreateNewGroup(
                          group: (context.read<RegisterGroupBloc>().state
                                  as RegisterGroupLoaded)
                              .group));
                      print(BlocProvider.of<AuthBloc>(context)
                          .state
                          .user!
                          .groupId);
                    }, "Create"),
                  ],
                ),
              ),
            );
          } else {
            return const CircularProgressIndicator.adaptive();
          }
        },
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
