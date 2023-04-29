import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/widgets/widgets.dart';

import '../../blocs/blocs.dart';


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
      
        @override
        Widget build(BuildContext context) {
        final screenHeight = MediaQuery.of(context).size.height;
        final screenWidth = MediaQuery.of(context).size.width;
        final textSize = MediaQuery.of(context).size.height;
        final margin = MediaQuery.of(context).size.height / 50;
          return context.read<ProfileBloc>().state is ProfileLoaded ? Container(
                      child: Column(
                        children: [
                          SizedBox(height: margin),
                          SizedBox(height: margin),
                          SizedBox(height: margin),
                          Container(
                            // show image from url
                            child: Image.network(context.read<ProfileBloc>().state.user.profilePicture!,
                                height: 300, width: 300),
                            // Image.asset(state.user.profilePicture!),
                          ),
                          IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.add_a_photo_outlined,
                                color: Colors.black,
                              )
                            ),
                          SizedBox(height: margin),
                          TextInput(
                            inputLabel: "Name",
                            // textEditController: nameController,
                            onSubmitted: (value) {},
                          ),
                          SizedBox(height: margin),
                          TextInput(
                            inputLabel: "Gender",
                            // textEditController: nameController,
                            onSubmitted: (value) {},
                          ),
                          SizedBox(height: margin),
                          TextInput(
                            inputLabel: "Birthday",
                            // textEditController: nameController,
                            onSubmitted: (value) {},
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
                          SizedBox(height: margin),
                          SizedBox(height: margin),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                                foregroundColor: Colors.white,
                                backgroundColor: Color(0xFFA89686
                                )
                            ),
                            onPressed: () { },
                            child: Text('Update'),
                          )
                        ],
                      ),
                    ): CircularProgressIndicator();
        }
}