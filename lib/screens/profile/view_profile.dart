import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/widgets/widgets.dart';

import '../../blocs/blocs.dart';


class EditScreen extends StatelessWidget {
  const EditScreen({super.key});
      
        @override
        Widget build(BuildContext context) {
        final screenHeight = MediaQuery.of(context).size.height;
        final screenWidth = MediaQuery.of(context).size.width;
        final textSize = MediaQuery.of(context).size.height;
        final margin = MediaQuery.of(context).size.height / 50;
          return context.read<ProfileBloc>().state is ProfileLoaded ? Container(












         
         
         
         
         
         
         
         
          ): CircularProgressIndicator();
      }
}