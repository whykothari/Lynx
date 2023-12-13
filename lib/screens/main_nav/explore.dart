import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/explore/explore_repo_factory.dart';
import 'package:lynx/screens/explores/explores.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static Widget exploreScreen() {
    return const ExploreScreen();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ExploreBloc(
        exploreRepository: context.read<ExploreRepository>(),
        authBloc: context.read<AuthBloc>(),
      )..add(LoadExplores()),
      child: BlocConsumer<ExploreBloc, ExploreState>(
        listener: (context, state) {
          if (state is ExploreError) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Error loading Explore!")),
            );
          }
        },
        builder: (context, state) {
          if (state is ExploreLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ExploreUnavailable) {
            return const Center(
                child: Text("Come back later for awesome Explores!"));
          } else if (state is ExploreLoaded) {
            // Replace this with your PageView builder.
            return ExploresPlayer(explores: state.explores);
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
