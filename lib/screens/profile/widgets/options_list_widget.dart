import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:lynx/blocs/profile/profile_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class OptionsWidgetList extends StatefulWidget {
  final Function changeOption;
  const OptionsWidgetList({super.key, required this.changeOption});

  @override
  State<OptionsWidgetList> createState() => _OptionsWidgetListState();
}

class _OptionsWidgetListState extends State<OptionsWidgetList> {
  // bool _activeStatus = false;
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
                        color: Colors.white,
                      ),
                    )
                  : const SizedBox.shrink(),
              backgroundColor: const Color(0xFFD7CCB5),
              elevation: 0,
              toolbarHeight: 90,
            ),
            body: Scaffold(
              backgroundColor: Colors.black,
              body: SafeArea(
                // TODO Remove this redundant blocbuilder
                child: BlocBuilder<ProfileBloc, ProfileState>(
                  builder: (context, state) {
                    if (state is ProfileLoading) {
                      return LoadingWidget.black;
                    } else if (state is ProfileLoaded) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.network(
                                    state.user.profilePicture!.isEmpty
                                        ? "https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA.."
                                        : state.user.profilePicture!,
                                    width: double.infinity,
                                    height: screenHeight / 1.5,
                                    fit: BoxFit.cover,
                                  ),
                                  const SizedBox(height: 16),
                                ],
                              ),
                            ),
                          ),
                          ListTile(
                            title: const Text('View Profile',
                                style: TextStyle(color: Colors.white)),
                            trailing: const Icon(Icons.arrow_forward),
                            onTap: () {
                              widget.changeOption(1);
                            },
                          ),
                          ListTile(
                            title: const Text('Settings',
                                style: TextStyle(color: Colors.white)),
                            trailing: const Icon(Icons.arrow_forward),
                            onTap: () {
                              widget.changeOption(2);
                            },
                          ),
                          // SwitchListTile(
                          //   value: _activeStatus,
                          //   onChanged: (bool? newValue) {
                          //     setState(() {
                          //       _activeStatus = newValue ?? false;
                          //     }); // Handle switch onChanged event
                          //   },
                          //   activeColor: Colors.green,
                          //   title: const Text("Active"),
                          //   subtitle: const Text(
                          //       "Tap here to let your friends know you're ready for Lynx",
                          //       style: TextStyle(fontSize: 12)),
                          // ),
                        ],
                      );
                    } else {
                      return const Center(child: Text("Something went wrong"));
                    }
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
