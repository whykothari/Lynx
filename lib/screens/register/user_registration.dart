// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:lynx/cubits/auth/auth_cubit.dart';
// import 'package:lynx/screens/register/register_profilepicture.dart';
// import 'package:lynx/screens/screens.dart';
// // import 'package:step_progress_indicator/step_progress_indicator.dart';

// import '/widgets/widgets.dart';
// import '../../blocs/blocs.dart';
// // import '../../cubits/cubits.dart';
// import '../../repositories/repositories.dart';
// // import 'onboarding_screens/screens.dart';
// // import 'widgets/widgets.dart';

// class UserRegistrationScreen extends StatelessWidget {
//   static const String routeName = '/register';

//   static Route route() {
//     return MaterialPageRoute(
//       settings: const RouteSettings(name: routeName),
//       builder: (context) => MultiBlocProvider(
//         providers: [
//           BlocProvider<RegisterBloc>(
//             create: (context) => RegisterBloc(
//               databaseRepository: context.read<DatabaseRepository>(),
//               storageRepository: context.read<StorageRepository>(),
//             ),
//           ),
//           // BlocProvider<AuthCubit>(
//           //   create: (context) => AuthCubit(
//           //     authRepository: context.read<AuthRepository>(),
//           //   ),
//           // ),
//         ],
//         child: UserRegistrationScreen(),
//       ),
//     );
//   }

//   static const List<Tab> tabs = <Tab>[
//     Tab(text: 'Name'),
//     Tab(text: 'Birthdate'),
//     Tab(text: 'Profile Picture'),
//     Tab(text: 'Gender'),
//     Tab(text: 'Hometown'),
//     Tab(text: 'Work'),
//     Tab(text: 'School'),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: tabs.length,
//       child: Builder(
//         builder: (BuildContext context) {
//           final TabController tabController = DefaultTabController.of(context)!;

//           context
//               .read<RegisterBloc>()
//               .add(StartRegisteration(tabController: tabController));

//           return Scaffold(
//             appBar: AppBar(
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back, color: Colors.black),
//                 onPressed: () => Navigator.of(context).pop(),
//               ),
//             ),
//             body: Padding(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 30.0,
//                 vertical: 50,
//               ),
//               child: BlocBuilder<RegisterBloc, RegisterState>(
//                 builder: (context, state) {
//                   if (state is RegisterLoading) {
//                     return const Center(
//                       child: CircularProgressIndicator(),
//                     );
//                   }
//                   if (state is RegisterLoaded) {
//                     return TabBarView(
//                       children: [
//                         RegisterName(state: state),
//                         RegisterBirthday(state: state),
//                         RegisterProfilePicture(state: state),
//                         RegisterGender(state: state),
//                         RegisterLocation(state: state),
//                         RegisterOccupation(state: state),
//                         RegisterSchool(state: state),
//                       ],
//                     );
//                   } else {
//                     return const Text('Something went wrong.');
//                   }
//                 },
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// class OnboardingScreenLayout extends StatelessWidget {
//   final List<Widget> children;
//   final int currentStep;
//   final void Function()? onPressed;

//   const OnboardingScreenLayout({
//     Key? key,
//     required this.children,
//     required this.currentStep,
//     required this.onPressed,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         return SingleChildScrollView(
//           child: ConstrainedBox(
//             constraints: BoxConstraints(
//               minWidth: constraints.maxWidth,
//               minHeight: constraints.maxHeight,
//             ),
//             child: IntrinsicHeight(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   ...children,
//                   const Spacer(),
//                   SizedBox(
//                     height: 75,
//                     child: Column(
//                       children: [
//                         StepProgressIndicator(
//                           totalSteps: 6,
//                           currentStep: currentStep,
//                           selectedColor: Theme.of(context).primaryColor,
//                           unselectedColor: Theme.of(context).backgroundColor,
//                         ),
//                         const SizedBox(height: 10),
//                         CustomButton(
//                           text: 'NEXT STEP',
//                           onPressed: onPressed,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
