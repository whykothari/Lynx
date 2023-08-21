import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/repositories.dart';

import '../matches/match_chat_list_holder.dart';
import '../matches/match_unavailable.dart';

class MatchesScreen extends StatefulWidget {
  const MatchesScreen({super.key});

  static const String routeName = '/matches';

  static Widget matchesScreen() {
    return BlocProvider<MatchBloc>(
      create: (context) => MatchBloc(
        groupBloc: context.read<GroupBloc>(),
        databaseRepository: context.read<DatabaseRepository>(),
      )..add(LoadMatches()),
      child: const MatchesScreen(),
    );
  }

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MatchBloc, MatchState>(
      builder: (context, state) {
        if (state is MatchLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        } else if (state is MatchLoaded) {
          return MatchesChatListHolderScreen(state: state);
        } else if (state is MatchUnavailable) {
          // TODO: Add a screen for when there are no matches
          return const MatchUnavailableScreen();
        } else {
          return const Text(
            'Something went wrong!',
            style: TextStyle(color: Colors.red),
          );
        }
      },
    );
  }
}

// @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//     final margin = MediaQuery.of(context).size.height / 50;
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         centerTitle: true,
//         title: SizedBox(
//           height: screenHeight / 15,
//           child: Image.asset(
//             'assets/images/logo_black.png',
//             fit: BoxFit.fitHeight,
//           ),
//         ),
//         backgroundColor: const Color(0xFFA89686),
//         elevation: 0,
//       ),
//       body: SafeArea(
//         child: Center(
//           child: Column(
//             children: [
//               SizedBox(height: margin),
//               // TODO: Implement search function
//               const TextInput(
//                 inputLabel: "Search",
//                 prefixIcon: Icon(Icons.search),
//               ),
//               ListView.builder(
//                 // itemCount: chatUsers.length,
//                 shrinkWrap: true,
//                 padding: const EdgeInsets.only(top: 16),
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemBuilder: (context, index) {
//                   return const ChatList(
//                     name: "Maggie",
//                     message: "Hello",
//                     time: "18:00",
//                   );
//                   // return ChatList(
//                   //   name: "Maggie",
//                   //   message: "Hello world",
//                   //   time: "18:00",
//                   //   isMessageRead: (index == 0 || index == 3) ? true : false,
//                   // );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
