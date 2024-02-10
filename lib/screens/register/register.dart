import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart' as auth_cubit;
import 'package:lynx/log.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/models/models.dart' as models;
import 'package:lynx/screens/register/widgets/register_widgets.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RegistrationStep {
  final Widget widget;
  final VoidCallback action;

  RegistrationStep({required this.widget, required this.action});
}

class Register extends StatefulWidget {
  const Register({super.key});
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
  late int currentStep; // Tracks the current registration step

  final List<Widget> registrationSteps = [
    const RegisterName(),
    const RegisterProfilePicture(),
    // const RegisterBirthday(),
    const RegisterAge(),
    const RegisterGender(),
    const RegisterHometown(),
    const RegisterOccupation(),
    const RegisterSchool(),
  ];

  @override
  void initState() {
    super.initState();
    currentStep = 0;
  }

  void _nextStep(BuildContext context) async {
    // Call the submit function for the current step
    if (currentStep < registrationSteps.length - 1) {
      setState(() {
        currentStep++;
      });
    } else if (currentStep == registrationSteps.length - 1) {
      // Submit data
      context.read<RegisterBloc>().add(CreateUser(
          user: (context.read<RegisterBloc>().state as RegisterLoaded).user));
      await context.read<AuthCubit>().checkIfUserRegistered();
      // print("Register Screen");
      // context.read<AuthCubit>().checkIfUserRegistered().then(
      //   (value) {
      //     print(context.read<AuthCubit>().state.runtimeType.toString());
      //     if (context.read<AuthBloc>().state is AuthUserChanged &&
      //         BlocProvider.of<AuthCubit>(context).state is AuthLoggedInState) {
      //       context.read<ProfileBloc>().add(LoadProfile(
      //           userId: context.read<AuthBloc>().state.authUser!.uid));
      //       context.read<GroupBloc>().add(LoadGroup(
      //           groupId: context.read<AuthBloc>().state.user?.groupId));
      //       Navigator.of(context).pushNamedAndRemoveUntil(
      //           BottomNav.routeName, (Route<dynamic> route) => false);
      //     }
      //   },
      // );
    }
  }

  void _backStep() {
    if (currentStep > 0) {
      setState(() {
        currentStep--;
      });
    } else if (currentStep == 0) {
      context.read<AuthCubit>().resetState();
      Navigator.of(context).pushReplacement(SplashScreen.route());
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = 100.h;
    return BlocProvider(
      create: (context) => RegisterBloc(
        userRepository: context.read<UserRepository>(),
        storageRepository: context.read<StorageRepository>(),
      )..add(
          StartRegisteration(
            user: models.User.empty.copyWith(
              id: context.read<AuthCubit>().getUserID(),
              phoneNumber: context.read<AuthCubit>().getPhoneNumber(),
            ),
          ),
        ),
      child: MultiBlocListener(
        listeners: [
          BlocListener<RegisterBloc, RegisterState>(
            listener: (BuildContext context, RegisterState state) {
              if (state is RegisterComplete) {
                context.read<AuthCubit>().checkIfUserRegistered();
              }
            },
          ),
          BlocListener<AuthCubit, auth_cubit.AuthState>(
            listenWhen: (previous, current) => previous != current,
            listener: (BuildContext context, auth_cubit.AuthState state) {
              // BlocProvider.of<AuthCubit>(context).checkIfUserRegistered();
              // print(BlocProvider.of<AuthBloc>(context).state);
              logger.i(state.runtimeType.toString());
              if (state is auth_cubit.AuthLoggedInState) {
                context
                    .read<AuthBloc>()
                    .add(LoadFirebaseUser(authUser: state.user));
                context
                    .read<ProfileBloc>()
                    .add(LoadProfile(userId: state.user.uid));
                context.read<GroupBloc>().add(LoadGroup(
                    groupId: context.read<AuthBloc>().state.user?.groupId));
                Navigator.of(context).pushNamedAndRemoveUntil(
                    BottomNav.routeName, (Route<dynamic> route) => false);
              }
            },
          ),
        ],
        child: BlocBuilder<RegisterBloc, RegisterState>(
          builder: (BuildContext context, RegisterState state) {
            if (state is RegisterLoaded) {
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
                      'assets/images/logo_app_icon.png',
                      fit: BoxFit.fitHeight,
                      color: const Color(0xFFD7CCB5),
                    ),
                  ),
                  // backgroundColor: Colors.black,
                  elevation: 0,
                ),
                body: Column(
                  children: [
                    Expanded(child: registrationSteps[currentStep]),
                    LinearProgressIndicator(
                      value: (currentStep + 1) / (registrationSteps.length + 1),
                      minHeight: 0.5.h,
                      color: const Color(0xFFD7CCB5),
                    ),
                    SizedBox(height: 2.h),
                    Button(
                      buttonLabel: currentStep == registrationSteps.length - 1
                          ? 'Submit'
                          : 'Next',
                      selectHandler: () => _nextStep(context),
                    ),
                    SizedBox(height: 4.h),
                  ],
                ),
              );
            } else {
              return LoadingWidget.white;
            }
          },
        ),
      ),
      // BlocConsumer<RegisterBloc, RegisterState>(
      //   listener: (BuildContext context, RegisterState state) {
      //     if (state is RegisterLoaded) {
      //       print("Register Screen");
      //       BlocProvider.of<AuthCubit>(context).checkIfUserRegistered();
      //       print(BlocProvider.of<AuthBloc>(context).state);
      //       print(context.read<AuthCubit>().state.runtimeType.toString());
      //       if (BlocProvider.of<AuthBloc>(context).state.status ==
      //               AuthStatus.authenticated &&
      //           BlocProvider.of<AuthCubit>(context).state
      //               is AuthLoggedInState) {
      //         print("Here");
      //         context.read<ProfileBloc>().add(LoadProfile(
      //             userId: context.read<AuthBloc>().state.authUser!.uid));
      //         print("Here2");
      //         context.read<GroupBloc>().add(LoadGroup(
      //             groupId: context.read<AuthBloc>().state.user?.groupId));
      //         print("Here3");
      //         Navigator.of(context).pushNamedAndRemoveUntil(
      //             BottomNav.routeName, (Route<dynamic> route) => false);
      //       }
      //     }
      //   },
      //   builder: (BuildContext context, RegisterState state) {
      //     if (state is RegisterLoading) {
      //       return const CircularProgressIndicator();
      //     } else if (state is RegisterLoaded) {
      //       return Scaffold(
      //         extendBodyBehindAppBar: true,
      //         appBar: AppBar(
      //           leading: IconButton(
      //             icon: const Icon(Icons.arrow_back, color: Colors.black),
      //             onPressed: () => _backStep(),
      //           ),
      //           centerTitle: true,
      //           title: SizedBox(
      //             height: screenHeight / 15,
      //             child: Image.asset(
      //               'assets/images/logo_black.png',
      //               fit: BoxFit.fitHeight,
      //             ),
      //           ),
      //           backgroundColor: const Color(0x00000000),
      //           elevation: 0,
      //         ),
      //         body: Column(
      //           children: [
      //             Expanded(child: registrationSteps[currentStep]),
      //             LinearProgressIndicator(
      //               value: (currentStep + 1) / (registrationSteps.length + 1),
      //               minHeight: 0.5.h,
      //               color: const Color(0xFFA89686),
      //               backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      //             ),
      //             SizedBox(height: 2.h),
      //             Button(
      //               () => _nextStep(context),
      //               currentStep == registrationSteps.length - 1
      //                   ? 'Submit'
      //                   : 'Next',
      //             ),
      //             SizedBox(height: 4.h),
      //           ],
      //         ),
      //       );
      //     }
      //     return const Text(
      //       'Something went wrong!',
      //       style: TextStyle(color: Colors.red),
      //     );
      //   },
      // ),
    );
  }
}
