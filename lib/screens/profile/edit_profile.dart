import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../blocs/blocs.dart';

class EditProfileWidget extends StatelessWidget {
  const EditProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final margin = 2.h;
    final state = BlocProvider.of<ProfileBloc>(context).state;
    return state is ProfileLoaded
        ? SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: margin),
                SizedBox(height: margin),
                SizedBox(height: margin),
                Image.network(
                  state.user.profilePicture!.isEmpty
                      ? "http:/https://avatars.githubusercontent.com/u/13423041?s=400&v=4"
                      : state.user.profilePicture!,
                  height: 300,
                  width: 300,
                ),
                IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.add_a_photo_outlined,
                      color: Colors.black,
                    )),
                SizedBox(height: margin),
                TextInput(
                  inputLabel: "Name",
                  // textEditController: nameController,
                  onSubmitted: (value) {},
                ),
                SizedBox(height: margin),
                Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: ListTile(
                            title: TextInput(
                              inputLabel: "Gender",
                              // textEditController: nameController,
                              onSubmitted: (value) {},
                            ),
                          ),
                        ),
                        Expanded(
                          child: ListTile(
                            title: TextInput(
                              inputLabel: "Birthday",
                              // textEditController: nameController,
                              onSubmitted: (value) {},
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                SizedBox(height: margin),
                TextInput(
                  inputLabel: "Hometown",
                  // textEditController: nameController,
                  onSubmitted: (value) {},
                ),
                SizedBox(height: margin),
                TextInput(
                  inputLabel: "Occupation",
                  // textEditController: nameController,
                  onSubmitted: (value) {},
                ),
                IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.add_a_photo_outlined,
                      color: Colors.black,
                    )),
                SizedBox(height: margin),
                SizedBox(height: margin),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                      foregroundColor: Colors.white,
                      backgroundColor: const Color(0xFFA89686)),
                  onPressed: () {},
                  child: Text(
                    "Update",
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium!
                        .copyWith(color: Colors.white),
                    textAlign: TextAlign.left,
                  ),
                )
              ],
            ),
          )
        : const CircularProgressIndicator();
  }
}
