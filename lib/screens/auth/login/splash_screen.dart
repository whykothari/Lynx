import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart' as blocs;
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SplashScreen extends StatelessWidget {
  static const String routeName = '/splash';

  const SplashScreen({super.key});

  static Route route() => MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) => const SplashScreen(),
      );

  @override
  Widget build(BuildContext context) {
    late String nextScreenRouteName = LoginScreen.routeName;
    return PopScope(
      canPop: false,
      child: BlocListener<blocs.AuthBloc, blocs.AuthState>(
        listenWhen: (previous, current) =>
            previous.status != current.status &&
            current.status == blocs.AuthStatus.authenticated,
        listener: (context, state) async {
          if (state.user != null) {
            if (context.read<AuthCubit>().state is! AuthLoggedInState) {
              await context.read<AuthCubit>().checkIfUserRegistered();
            }

            if (context.mounted) {
              if (context.read<AuthCubit>().state is AuthLoggedInState) {
                context.read<blocs.ProfileBloc>().add(blocs.LoadProfile(
                    userId:
                        context.read<blocs.AuthBloc>().state.authUser!.uid));
                context.read<blocs.GroupBloc>().add(blocs.LoadGroup(
                    groupId:
                        context.read<blocs.AuthBloc>().state.user?.groupId));
                Navigator.of(context).pushNamed(BottomNav.routeName);
              } else {
                context.read<AuthCubit>().resetState();
                nextScreenRouteName = LoginScreen.routeName;
              }
            }
          } else {
            nextScreenRouteName = LoginScreen.routeName;
          }
          /*if (state.status == blocs.AuthStatus.unauthenticated) {
            print("BLOC - UNAUTHENTICATED");
            nextScreenRouteName = LoginScreen.routeName;
            // Timer(
            //   const Duration(seconds: 1),
            //   () => Future.delayed(Duration.zero,
            //       () => Navigator.of(context).pushNamed(LoginScreen.routeName)),
            // );
          } else if (state.status == blocs.AuthStatus.authenticated) {
            if (context.read<AuthCubit>().state
                is AuthNewUserRegistrationState) {
              nextScreenRouteName = Register.routeName;
              // Timer(
              //   const Duration(seconds: 1),
              //   () => Future.delayed(Duration.zero,
              //       () => Navigator.of(context).pushNamed(Register.routeName)),
              // );
            } else if (context.read<AuthCubit>().state is AuthLoggedInState) {
              nextScreenRouteName = BottomNav.routeName;
              // Timer(const Duration(seconds: 1), () {
              //   context.read<blocs.ProfileBloc>().add(blocs.LoadProfile(
              //       userId:
              //           context.read<blocs.AuthBloc>().state.authUser!.uid));
              //   context.read<blocs.GroupBloc>().add(blocs.LoadGroup(
              //       groupId:
              //           context.read<blocs.AuthBloc>().state.user?.groupId));
              //   Future.delayed(Duration.zero,
              //       () => Navigator.of(context).pushNamed(BottomNav.routeName));
              // });
            }
          }*/
        },
        child: Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 10.h),
                  child: Image.asset(
                    'assets/images/logo_and_name_white.png',
                    color: const Color(0xFFD7CCB5),
                  ),
                ),
                SizedBox(height: 10.h),
                Button(
                    buttonLabel: "Continue",
                    selectHandler: () {
                      if (nextScreenRouteName == BottomNav.routeName) {
                        context.read<blocs.ProfileBloc>().add(blocs.LoadProfile(
                            userId: context
                                .read<blocs.AuthBloc>()
                                .state
                                .authUser!
                                .uid));
                        context.read<blocs.GroupBloc>().add(blocs.LoadGroup(
                            groupId: context
                                .read<blocs.AuthBloc>()
                                .state
                                .user
                                ?.groupId));
                      }
                      Navigator.of(context).pushNamed(nextScreenRouteName);
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
