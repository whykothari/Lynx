import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mailto/mailto.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/blocs/profile/profile_bloc.dart';
import 'package:lynx/widgets/widgets.dart';

class OptionsWidgetList extends StatefulWidget {
  final Function changeOption;
  const OptionsWidgetList({super.key, required this.changeOption});

  @override
  State<OptionsWidgetList> createState() => _OptionsWidgetListState();
}

class _OptionsWidgetListState extends State<OptionsWidgetList> {
  // bool _activeStatus = false;
  launchMailto(String subject) async {
    final mailtoLink = Mailto(
      to: ['adam@lynxtonight.app'],
      cc: [],
      subject: subject,
      body: '',
    );
    // Convert the Mailto instance into a string.
    // Use either Dart's string interpolation
    // or the toString() method.
    print(mailtoLink.toString());
    await launchUrl(Uri.parse(mailtoLink.toString()));
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = 100.h;
    // final screenWidth = MediaQuery.of(context).size.width;
    // final margin = MediaQuery.of(context).size.height / 50;

    return DefaultTabController(
      length: 2,
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              automaticallyImplyLeading: false,
              title: (state is ProfileLoaded)
                  ? Text(
                      state.user.name,
                      style: const TextStyle(
                        fontSize: 38.29,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    )
                  : const SizedBox.shrink(),
              backgroundColor: const Color(0xFFD7CCB5),
              elevation: 0,
              toolbarHeight: 70,
            ),
            body: Scaffold(
                backgroundColor: Colors.black,
                body: state is ProfileLoading
                    ? LoadingWidget.black
                    : state is ProfileLoaded
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.network(
                                state.user.profilePicture!.isEmpty
                                    ? "https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA.."
                                    : state.user.profilePicture!,
                                width: double.infinity,
                                height: screenHeight / 2.2,
                                fit: BoxFit.cover,
                              ),
                              Expanded(
                                child: SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ListTile(
                                        title: const Text('View Profile',
                                            style:
                                                TextStyle(color: Colors.white)),
                                        trailing:
                                            const Icon(Icons.arrow_forward),
                                        onTap: () {
                                          widget.changeOption(1);
                                        },
                                      ),
                                      ListTile(
                                        title: const Text('Provide Feedback',
                                            style:
                                                TextStyle(color: Colors.white)),
                                        trailing:
                                            const Icon(Icons.arrow_forward),
                                        onTap: () {
                                          launchMailto('Feedback for Lynx!');
                                        },
                                      ),
                                      ListTile(
                                        title: const Text('Report a Bug!',
                                            style:
                                                TextStyle(color: Colors.white)),
                                        trailing:
                                            const Icon(Icons.arrow_forward),
                                        onTap: () {
                                          launchMailto(
                                              'I found a bug in Lynx!');
                                        },
                                      ),
                                      ListTile(
                                        title: const Text('Settings',
                                            style:
                                                TextStyle(color: Colors.white)),
                                        trailing:
                                            const Icon(Icons.arrow_forward),
                                        onTap: () {
                                          widget.changeOption(2);
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          )
                        : const Center(child: Text("Something went wrong"))),
          );
        },
      ),
    );
  }
}
