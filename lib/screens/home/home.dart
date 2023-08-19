import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/database_repository.dart';
import 'package:lynx/widgets/home_screen/group_squares.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:blurry/blurry.dart';
import 'package:clean_dialog/clean_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home';

  static Widget homeScreen() {
    return BlocProvider<SwipeBloc>(
      create: (context) => SwipeBloc(
        groupBloc: context.read<GroupBloc>(),
        databaseRepository: context.read<DatabaseRepository>(),
      )..add(LoadGroups()),
      child: const HomeScreen(),
    );
  }

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SwipeBloc, SwipeState>(
      builder: (context, state) {
        // final state = BlocProvider.of<SwipeBloc>(context).state;
        if (state is SwipeLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        if (state is SwipeLoaded) {
          return SwipeLoadedHomeScreen(state: state);
        }
        if (state is SwipeMatched) {
          return SwipeMatchedHomeScreen(state: state);
        }
        if (state is SwipeError) {
          return const Scaffold(
            body: Center(
              child: Text(
                'There aren\'t any groups to swipe on.',
                style: TextStyle(color: Colors.red),
              ),
            ),
          );
        } else {
          return const Scaffold(
            body: Center(
              child: Text(
                'Something went wrong.',
                style: TextStyle(color: Colors.red),
              ),
            ),
          );
        }
      },
    );
  }
}

class SwipeMatchedHomeScreen extends StatelessWidget {
  const SwipeMatchedHomeScreen({
    Key? key,
    required this.state,
  }) : super(key: key);

  final SwipeMatched state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CleanDialog(
              title: 'Congrats!',
              content: 'It\'s a match!',
              backgroundColor: const Color(0XFF27ae61),
              titleTextStyle: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
              contentTextStyle:
                  const TextStyle(fontSize: 16, color: Colors.white),
              actions: [
                CleanDialogActionButtons(
                  actionTitle: 'Back to swiping',
                  onPressed: () => context.read<SwipeBloc>().add(LoadGroups()),
                ),
                CleanDialogActionButtons(
                  actionTitle: 'Send a message',
                  textColor: const Color(0XFF27ae61),
                  onPressed: () {},
                ),
              ],
            ),
            // Text(
            //   'Congrats, it\'s a match!',
            //   style: Theme.of(context).textTheme.headline2,
            // ),
            // const SizedBox(height: 20),
            // Text(
            //   'You and ${state.group.name} have liked each other!',
            //   style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            //         fontWeight: FontWeight.normal,
            //       ),
            // ),
            // const SizedBox(height: 20),
            // Button(
            //   () {},
            //   'SEND A MESSAGE',
            // ),
            // const SizedBox(height: 10),
            // Button(
            //   () => context.read<SwipeBloc>().add(LoadGroups()),
            //   'BACK TO SWIPING',
            // ),
          ],
        ),
      ),
    );
  }
}

class SwipeLoadedHomeScreen extends StatelessWidget {
  final SwipeLoaded state;
  const SwipeLoadedHomeScreen({
    Key? key,
    required this.state,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final groups = state.groups;

    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          centerTitle: true,
          automaticallyImplyLeading: false,
          title: SizedBox(
            height: screenHeight / 15,
            child: Image.asset(
              'assets/images/logo_black.png',
              fit: BoxFit.fitHeight,
            ),
          ),
          backgroundColor: const Color(0xFFA89686),
          elevation: 0,
        ),
        body: SafeArea(
          child: Stack(
              children:
                  groups.map((group) => GroupSquares(group: group)).toList()),
        ));
  }
  }
// Pop-up screen code

//child: Blurry.error(
//                     title: 'No Active Group',
//                     description:
//                         'You must create aa group to start swiping and meet other Lynx users!',
//                     confirmButtonText: 'Create a group',
//                     onConfirmButtonPressed: () {})

class NoActiveGroupPopup extends StatelessWidget {
  const NoActiveGroupPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            body: Center(
              child:Blurry.error(
                     title: 'No Active Group',
                    description:
                         'You must create aa group to start swiping and meet other Lynx users!',
                    confirmButtonText: 'Create a group',
                     onConfirmButtonPressed: () {})
                     )
                     );
}
}
