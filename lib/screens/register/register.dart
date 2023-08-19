import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';

class Register extends StatefulWidget {
  int index = 0;
  const Register({super.key, required this.index});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterBloc, RegisterState>(
      builder: (context, state) {
        
        return Container();
      },
    )
    // TODO: implement build
    // throw UnimplementedError();
  }
}