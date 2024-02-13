import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart' as auth_cubit;
import 'package:lynx/screens/auth/login/phone_number_screen.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const String routeName = '/login';

  static Route route() {
    return MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) {
        // print(context.read<AuthBloc>().state.status);
        // return BlocProvider.of<AuthBloc>(context).state.status ==
        //         AuthStatus.unauthenticated
        //     ? const LoginScreen()
        //     : const BottomNav();
        return const LoginScreen();
      },
    );
  }

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController codeConfirmController = TextEditingController();
  final screenHeight = 100.h;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFFD7CCB5)),
          onPressed: () {
            context.read<AuthCubit>().resetState();
            Navigator.of(context).pop();
          },
        ),
        toolbarHeight: screenHeight / 13,
        centerTitle: true,
        title: SizedBox(
          height: screenHeight / 15,
          child: Image.asset(
            'assets/images/logo_black.png',
            color: const Color(0xFFD7CCB5),
            // fit: BoxFit.fitHeight,
          ),
        ),
        elevation: 0,
      ),
      body: BlocConsumer<AuthCubit, auth_cubit.AuthState>(
        listenWhen: (previous, current) => previous != current,
        listener: (context, state) {
          if (state is auth_cubit.AuthErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Authentication Failure',
                    style: TextStyle(color: Colors.red)),
              ),
            );
          } else if (state is auth_cubit.AuthNewUserRegistrationState) {
            Navigator.of(context).pushNamedAndRemoveUntil(
                Register.routeName, (Route<dynamic> route) => false);
          } else if (state is auth_cubit.AuthLoggedInState) {
            context
                .read<ProfileBloc>()
                .add(LoadProfile(userId: state.user.uid));
            context.read<GroupBloc>().add(LoadGroup(
                groupId: context.read<AuthBloc>().state.user?.groupId));
            Navigator.of(context).pushReplacementNamed(BottomNav.routeName);
          }
        },
        builder: (context, state) {
          if (state is auth_cubit.AuthInitialState) {
            return PhoneNumberScreen(
                phoneNumberController: phoneNumberController);
          } else if (state is auth_cubit.AuthCodeSentState) {
            return CodeScreen(codeConfirmController: codeConfirmController);
          } else {
            return LoadingWidget.black;
          }
          // else if (BlocProvider.of<AuthBloc>(context).state.status ==
          //     AuthStatus.authenticated) {
          //   if (state is auth_cubit.AuthNewUserRegistrationState) {
          //     Timer(
          //         const Duration(seconds: 1),
          //         () => Future.delayed(
          //             Duration.zero,
          //             () => Navigator.of(context)
          //                 .pushReplacementNamed(Register.routeName)));
          //   } else if (state is auth_cubit.AuthLoggedInState) {
          //     // TODO: move to listener
          //     context.read<ProfileBloc>().add(LoadProfile(
          //         userId: context.read<AuthBloc>().state.authUser!.uid));
          //     context.read<GroupBloc>().add(LoadGroup(
          //         groupId: context.read<AuthBloc>().state.user?.groupId));
          //     Timer(
          //         const Duration(seconds: 1),
          //         () => Future.delayed(
          //             Duration.zero,
          //             () => Navigator.of(context)
          //                 .pushReplacementNamed(BottomNav.routeName)));
          //   }
          // }
          // else if (state is AuthLoadingState) {
          // }
        },
      ),
    );
  }
}
