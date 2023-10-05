import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:blurry/blurry.dart';

import 'package:lynx/screens/home/swipe_matched.dart';

import '../home/swipe_loaded.dart';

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
          return Scaffold(
            body: Center(
              child: Blurry.error(
                title: 'There aren\'t any groups to swipe on.',
                description:
                    'We\'ll be back soon with more groups to swipe on!',
                confirmButtonText: 'Well notify you.',
                onConfirmButtonPressed: () {},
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
