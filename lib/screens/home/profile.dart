import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';

import '../../repositories/repositories.dart';

import '../../repositories/repositories.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String routeName = '/profile';

  static Route route() => MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) {
        print(BlocProvider.of<AuthCubit>(context).state);

        return const ProfileScreen();
      }
      //   return BlocProvider.of<AuthCubit>(context).state is AuthLoggedOutState
      //       ? const SplashScreen()
      //       : BlocProvider.of<AuthCubit>(context).state
      //               is AuthNewUserRegistrationState
      //           ? const CreateProfile()
      //           : BlocProvider<ProfileBloc>(
      //               create: (context) => ProfileBloc(
      //                 authCubit: BlocProvider.of<AuthCubit>(context),
      //                 databaseRepository: context.read<DatabaseRepository>(),
      //                 locationRepository: context.read<LocationRepository>(),
      //               )..add(
      //                   LoadProfile(
      //                       userId: (BlocProvider.of<AuthCubit>(context).state
      //                               as AuthLoggedInState)
      //                           .user
      //                           .uid),
      //                 ),
      //               child: const ProfileScreen(),
      //             );
      // },
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        // title: const Text("LYNX"),
        title: Container(
          width: 50,
          child: Image.asset('assets/images/logo_black.png'),
        ),
        backgroundColor: const Color(0x00000000),
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ProfileLoaded) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 50),
                    // show image from url
                    child: Image.network(state.user.profilePicture!,
                        height: 300, width: 300),
                    // Image.asset(state.user.profilePicture!),
                  ),
                  Expanded(
                    child: Column(
                        // alignment: Alignment.bottomCenter,
                        children: [
                          Text(
                            "Profile Screen of ${state.user.name}",
                            // TODO: fontSize should be proportional to screen size
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w700),
                          ),
                          Text(
                            "Age-${state.user.age}",
                            // TODO: fontSize should be proportional to screen size
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w700),
                          ),
                          Text(
                            "Hometown-${state.user.hometown}",
                            // TODO: fontSize should be proportional to screen size
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w700),
                          ),
                          Text(
                            "Occupation-${state.user.occupation}",
                            // TODO: fontSize should be proportional to screen size
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w700),
                          ),
                          Text(
                            "School-${state.user.school}",
                            // TODO: fontSize should be proportional to screen size
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w700),
                          ),
                          Text(
                            "Sex-${state.user.sex}",
                            // TODO: fontSize should be proportional to screen size
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w700),
                          ),
                        ]),
                  ),
                  const Expanded(
                    child: Align(
                      // alignment: Alignment.bottomCenter,
                      child: Text(
                          "LYNX creates in person connections between groups."),
                    ),
                  ),
                  Button(
                      () => BlocProvider.of<AuthCubit>(context).signOut().then(
                            (ctx) => Navigator.of(context)
                                .pushNamedAndRemoveUntil(
                                    SplashScreen.routeName, (route) => false),
                          ),
                      "Sign Out"),
                  // Button(() => Navigator.of(context).pop(), "Back"),
                  // Expanded(
                  //   child: Align(
                  //     alignment: Alignment.bottomCenter,
                  //     child: OutlinedButton(
                  //       onPressed: () {
                  //         Navigator.push(
                  //           context,
                  //           MaterialPageRoute(
                  //               builder: (context) => const RegisterScreen()),
                  //         );
                  //       },
                  //       child: const Text("Get Started"),
                  //     ),
                  //   ),
                  // ),
                  // const SizedBox(height: 50),
                ],
              );
            } else {
              return const Center(child: Text("Something went wrong"));
            }
          },
        ),
      ),
      // ),
    );
  }
}
