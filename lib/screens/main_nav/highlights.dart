// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:lynx/screens/highlights/highlights.dart';

// class HighlightScreen extends StatelessWidget {
//   const HighlightScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => ReelsBloc()..add(FetchReels()),
//       child: BlocConsumer<ReelsBloc, ReelsState>(
//         listener: (context, state) {
//           if (state is ReelsError) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(content: Text("Error loading reels!")),
//             );
//           }
//         },
//         builder: (context, state) {
//           if (state is ReelsLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (state is ReelsEmpty) {
//             return const Center(
//                 child: Text("Come back later for awesome reels!"));
//           } else if (state is ReelsLoaded) {
//             // Replace this with your PageView builder.
//             return HighlightsPlayer(reels: state.reels);
//           } else {
//             return const SizedBox.shrink();
//           }
//         },
//       ),
//     );
//   }
// }
