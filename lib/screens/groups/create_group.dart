import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart' as models;
import 'package:lynx/widgets/widgets.dart';
import 'create_group/plantonight.dart';
import 'create_group/groupmembers.dart';
import 'create_group/city.dart';

class CreateGroup extends StatefulWidget {
  const CreateGroup({super.key});

  static const String routeName = '/createGroup';

  @override
  State<CreateGroup> createState() => _CreateGroupState();
}

class _CreateGroupState extends State<CreateGroup> {
  @override
  Widget build(BuildContext context) {
    if (context.read<RegisterGroupBloc>().state is RegisterGroupLoading) {
      final user = BlocProvider.of<AuthBloc>(context).state.user;
      if (user != null) {
        context.read<RegisterGroupBloc>().add(StartGroupRegistration(
            group: models.Group.empty.copyWith(members: [user.userCard()])));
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
            IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.add_a_photo_outlined,
                  color: Colors.black,
                )),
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
            Card(
              color: const Color(0XFFEEEEE),
              elevation: 0,
              margin: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 0,
              ),
              child: ListTile(
                trailing: const Icon(Icons.arrow_forward_ios_rounded),
                title: const Text("Tonight's Plan"),
                onTap: () {
                  Navigator.of(context).pushNamed(
                    PlanTonight.routeName,
                  );
                },
              ),
            ),
            _buildDivider(),
            Card(
              color: const Color(0XFFEEEEE),
              elevation: 0,
              margin: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 0,
              ),
              child: ListTile(
                trailing: const Icon(Icons.arrow_forward_ios_rounded),
                title: const Text("City"),
                onTap: () {
                  Navigator.of(context).pushNamed(
                    City.routeName,
                  );
                },
              ),
            ),
            _buildDivider(),
            Card(
              color: const Color(0XFFEEEEE),
              elevation: 0,
              margin: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 0,
              ),
              child: ListTile(
                trailing: const Icon(Icons.arrow_forward_ios_rounded),
                title: const Text("Group Members"),
                onTap: () {
                  Navigator.of(context).pushNamed(
                    GroupMembers.routeName,
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
            Button(() {
              print("CREATING GROUP!");
              context.read<RegisterGroupBloc>().add(CreateNewGroup(
                  group: (BlocProvider.of<RegisterGroupBloc>(context).state
                          as RegisterGroupLoaded)
                      .group));
            }, "Create"),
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
