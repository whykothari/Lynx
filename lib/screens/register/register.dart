import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/models/models.dart' as models;
import 'package:lynx/screens/register/widgets/register_widgets.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

class RegistrationStep {
  final Widget widget;
  final VoidCallback action;

  RegistrationStep({required this.widget, required this.action});
}

class Register extends StatefulWidget {
  const Register({Key? key}) : super(key: key);
  static const String routeName = '/register';

  static Route route() {
    return MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) => const Register(),
    );
  }

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  int currentStep = 0; // Tracks the current registration step

  final List<Widget> registrationSteps = [
    const RegisterName(),
    const RegisterProfilePicture(),
    const RegisterBirthday(),
    const RegisterGender(),
    const RegisterHometown(),
    const RegisterOccupation(),
    const RegisterSchool(),
  ];

  void _nextStep(context) async {
    // Call the submit function for the current step
    if (currentStep < registrationSteps.length - 1) {
      setState(() {
        currentStep++;
      });
    } else if (currentStep == registrationSteps.length - 1) {
      // Submit data
      BlocProvider.of<RegisterBloc>(context).add(CreateUser(
          user: (BlocProvider.of<RegisterBloc>(context).state as RegisterLoaded)
              .user));
      await BlocProvider.of<AuthCubit>(context).checkIfUserRegistered();
      print(BlocProvider.of<AuthCubit>(context).state.runtimeType.toString());
      if (BlocProvider.of<AuthCubit>(context).state is AuthLoggedInState) {
        context.read<ProfileBloc>().add(
            LoadProfile(userId: context.read<AuthBloc>().state.authUser!.uid));
        context.read<GroupBloc>().add(LoadGroup(
            groupId: context.read<AuthBloc>().state.user != null
                ? context.read<AuthBloc>().state.user!.groupId
                : null));
        Navigator.of(context).pushNamedAndRemoveUntil(
            BottomNav.routeName, (Route<dynamic> route) => false);
      }
    }
  }

  void _backStep() {
    if (currentStep > 0) {
      setState(() {
        currentStep--;
      });
    } else if (currentStep == 0) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final margin = MediaQuery.of(context).size.height / 50;
    return BlocProvider(
      create: (context) => RegisterBloc(
        userRepository: context.read<UserRepository>(),
        storageRepository: context.read<StorageRepository>(),
      )..add(
          StartRegisteration(
            user: models.User.empty.copyWith(
              id: BlocProvider.of<AuthCubit>(context).getUserID(),
              phoneNumber: BlocProvider.of<AuthCubit>(context).getPhoneNumber(),
            ),
          ),
        ),
      child: BlocBuilder<RegisterBloc, RegisterState>(
        builder: (context, state) {
          if (state is RegisterLoading) {
            return const CircularProgressIndicator();
          } else if (state is RegisterLoaded) {
            return Scaffold(
              extendBodyBehindAppBar: true,
              appBar: AppBar(
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => _backStep(),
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
              body: Column(
                children: [
                  Expanded(child: registrationSteps[currentStep]),
                  LinearProgressIndicator(
                    value: (currentStep + 1) / registrationSteps.length,
                    backgroundColor: Colors.grey,
                  ),
                  SizedBox(height: 1 * margin),
                  Button(
                    () => _nextStep(context),
                    currentStep == registrationSteps.length - 1
                        ? 'Submit'
                        : 'Next',
                  ),
                  SizedBox(height: 1.5 * margin),
                ],
              ),
            );
          }
          return const Text(
            'Something went wrong!',
            style: TextStyle(color: Colors.red),
          );
        },
      ),
    );
  }
}
