// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:lynx/cubits/auth/auth_cubit.dart';
// import 'package:lynx/cubits/auth/auth_state.dart';
// import 'package:lynx/repositories/repositories.dart';
// import 'package:lynx/screens/screens.dart';

// import 'package:lynx/blocs/blocs.dart';

// class AuthenticatedParentWidget extends StatefulWidget {
//   const AuthenticatedParentWidget({super.key});

//   static const String routeName = '/authenticated_parent_widget';

//   static Route route() {
//     return MaterialPageRoute(
//       settings: const RouteSettings(name: routeName),
//       builder: (context) {
//         return BlocProvider.of<AuthBloc>(context).state.status ==
//                 AuthStatus.unauthenticated
//             ? const SplashScreen()
//             : BlocProvider.of<AuthCubit>(context).state
//                     is AuthNewUserRegistrationState
//                 ? const Register()
//                 : const AuthenticatedParentWidget();
//       },
//     );
//   }

//   @override
//   State<AuthenticatedParentWidget> createState() =>
//       _AuthenticatedParentWidgetState();
// }

// class _AuthenticatedParentWidgetState extends State<AuthenticatedParentWidget> {
//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider<ProfileBloc>(
//           create: (context) => ProfileBloc(
//             authBloc: context.read<AuthBloc>(),
//             userRepository: context.read<UserRepository>(),
//           )..add(LoadProfile(
//               userId: context.read<AuthBloc>().state.authUser!.uid)),
//         ),
//         BlocProvider<GroupBloc>(
//           create: (context) => GroupBloc(
//             authBloc: context.read<AuthBloc>(),
//             userRepository: context.read<UserRepository>(),
//             groupRepository: context.read<GroupRepository>(),
//           )..add(LoadGroup(
//               groupId: context.read<AuthBloc>().state.user != null
//                   ? context.read<AuthBloc>().state.user!.groupId
//                   : null)),
//         ),
//         BlocProvider<ExploreBloc>(
//           create: (context) => ExploreBloc(
//             authBloc: context.read<AuthBloc>(),
//             exploreRepository: context.read<ExploreRepository>(),
//           )..add(LoadExplores()),
//         ),
//       ],
//       child: context.read<AuthBloc>().state.status == AuthStatus.authenticated
//           ? const BottomNav()
//           : Scaffold(
//               backgroundColor: const Color(0xFFD7CCB5),
//               body: SafeArea(
//                 child: Column(
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(
//                           top: MediaQuery.of(context).size.height / 8),
//                       child:
//                           Image.asset('assets/images/logo_and_name_white.png'),
//                     ),
//                     const CircularProgressIndicator(
//                       color: const Color(0xFF3D405B),
//                     ),
//                     SizedBox(height: screenHeight / 10),
//                     const SizedBox(height: 50),
//                   ],
//                 ),
//               ),
//             ),
//     );
//   }
// }
