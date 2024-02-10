import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/screens/explores/explores.dart';
import 'package:lynx/widgets/widgets.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static Widget exploreScreen() {
    return BlocProvider(
      create: (ct) => ExploreBloc(
        exploreRepository: ct.read<ExploreRepository>(),
        authBloc: ct.read<AuthBloc>(),
      )..add(LoadExplores()),
      child: const ExploreScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ExploreBloc, ExploreState>(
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
          return const ColoredBox(
            color: Colors.black,
            child: Center(
              child: Column(
                children: [
                  Text("Come back later for awesome Explores!"),
                ],
              ),
            ),
          );
        } else if (st is FavoritesUnavailable) {
          return ColoredBox(
            color: Colors.black,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 20.h),
                  Text("You have no favorites yet!",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold)),
                  SizedBox(height: 5.h),
                  Button(
                    buttonLabel: "Back",
                    selectHandler: () =>
                        ct.read<ExploreBloc>().add(LoadExplores()),
                  ),
                ],
              ),
            ),
          );
          // } else if (st is BookmarksUnavailable) {
          //   return ColoredBox(
          //     color: Colors.black,
          //     child: Center(
          //       child: Column(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: [
          //           SizedBox(height: 20.h),
          //           Text("You have no bookmarks yet!",
          //               style: TextStyle(
          //                   color: Colors.white,
          //                   fontSize: 16.sp,
          //                   fontWeight: FontWeight.bold)),
          //           SizedBox(height: 5.h),
          //           Button(
          //             buttonLabel: "Back",
          //             selectHandler: () =>
          //                 ct.read<ExploreBloc>().add(LoadExplores()),
          //           ),
          //         ],
          //       ),
          //     ),
          //   );
        } else if (st is ExploreLoaded) {
          // Replace this with your PageView builder.
          return ExploresPlayer(explores: st.explores);
        } else if (st is FavoritesLoaded) {
          // Replace this with your PageView builder.
          return ExploresPlayer(explores: st.explores);
          // } else if (st is BookmarksLoaded) {
          //   // Replace this with your PageView builder.
          //   return ExploresPlayer(explores: st.explores);
        } else {
          return const SnackBar(content: Text("Error loading Explore!"));
        }
      },
    );
  }
}
