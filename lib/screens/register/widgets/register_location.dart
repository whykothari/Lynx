import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lynx/widgets/widgets.dart';
import 'package:lynx/blocs/register/register_bloc.dart';
import 'package:lynx/models/location.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RegisterLocation extends StatefulWidget {
  const RegisterLocation({super.key});
  static const String routeName = '/registerLocation';

  @override
  State<RegisterLocation> createState() => _RegisterLocationState();
}

class _RegisterLocationState extends State<RegisterLocation> {
  final TextEditingController locationController = TextEditingController();

  void updateLocation(BuildContext context, String value) {
    context.read<RegisterBloc>().add(ContinueRegistration(
        user: (context.read<RegisterBloc>().state as RegisterLoaded)
            .user
            .copyWith(
                location: const Location(latitude: 0, longitude: 0)
                    .copyWith(name: value))));
    print((context.read<RegisterBloc>().state as RegisterLoaded).user);
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = 100.h;
    final screenWidth = 100.w;
    final margin = 2.h;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        title: SizedBox(
          height: screenHeight / 15,
          child: Image.asset(
            'assets/images/logo_black.png',
            fit: BoxFit.fitHeight,
          ),
        ),
        backgroundColor: const Color(0x00000000),
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 8.h),
              Text(
                "Location",
                style: TextStyle(
                  fontSize: 5.h,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 3.h),
              // TODO: Make scroll_input.dart widget
              TextInput(
                inputLabel: "Enter your location",
                onChanged: (value) {
                  updateLocation(context, value);
                },
              ),
              // RestrictedInput(length: 8, textEditController: locationController,),
              SizedBox(
                height: screenHeight / 10,
                width: screenWidth / 1.2,
                child: Text(
                  "Your location will appear on Lynx.",
                  style: TextStyle(
                    fontSize: 2.h,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
