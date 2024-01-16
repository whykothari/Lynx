import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/explore/explore_repo_factory.dart';
import 'package:lynx/screens/explores/explores.dart';
import 'package:lynx/widgets/widgets.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static Widget exploreScreen() {
    return const ExploreScreen();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (ct) => ExploreBloc(
        exploreRepository: ct.read<ExploreRepository>(),
        authBloc: ct.read<AuthBloc>(),
      )..add(LoadExplores()),
      child: BlocConsumer<ExploreBloc, ExploreState>(
        listener: (ct, st) {
          if (st is ExploreError) {
            ScaffoldMessenger.of(ct).showSnackBar(
              const SnackBar(content: Text("Error loading Explore!")),
            );
          }
        },
        builder: (ct, st) {
          if (st is ExploreLoading) {
            return LoadingWidget.black;
          } else if (st is ExploreUnavailable) {
            return const Center(
                child: Text("Come back later for awesome Explores!"));
          } else if (st is ExploreLoaded) {
            // Replace this with your PageView builder.
            return ExploresPlayer(explores: st.explores);
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
