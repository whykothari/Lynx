import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/repositories.dart';

import 'package:lynx/screens/home/swipes.dart';
import 'package:lynx/widgets/widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home';

  static Widget homeScreen() {
    return BlocProvider<SwipeBloc>(
      create: (context) => SwipeBloc(
        groupBloc: context.read<GroupBloc>(),
        swipeRepository: context.read<SwipeRepository>(),
        matchRepository: context.read<MatchRepository>(),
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
          return LoadingWidget.black;
        }
        if (state is SwipeLoaded) {
          return SwipeLoadedHomeScreen(state: state);
        }
        if (state is SwipeMatched) {
          return const SwipeMatchedHomeScreen();
        }
        if (state is SwipeNoGroup) {
          return const NoActiveGroupPopup();
        }
        if (state is SwipeError) {
          return const SwipeUnavailableScreen();
        } else {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: Text(
                'Something went wrong.',
                style: TextStyle(color: Color(0xFFD7CCB5)),
              ),
            ),
          );
        }
      },
    );
  }
}
