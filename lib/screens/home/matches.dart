import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/models/models.dart' as lynx_models;
import 'package:lynx/widgets/match_chats/chat_list_item.dart';
import 'package:blurry/blurry.dart';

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
          return const CircularProgressIndicator();
// =======
//           return Scaffold(
//             body: Center(
//                 child: Blurry.error(
//                     title: 'No matches to show',
//                     description:
//                         'Keep swiping to match with other groups',
//                     confirmButtonText: 'Start swiping',
//                     onConfirmButtonPressed: () {})),
//           );
        } else if (state is MatchUnavailable) {
          // TODO: Add a screen for when there are no matches
          return const MatchUnavailableScreen();
        } else if (state is MatchLoaded) {
          return MatchesListScreen(state: state);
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

class MatchesListScreen extends StatelessWidget {
  final MatchLoaded state;
  const MatchesListScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    const headerColor = Color(0xFFA89686);
    final List<lynx_models.Match> matches = state.matches;
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.13,
            color: headerColor,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // TODO: Use hamburger icon button instead
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: const [
                    Text(
                      '...',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const Align(
                  alignment: Alignment(0, 0.6),
                  child: Text(
                    'Matches',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 38.85,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: //TODO: Use a search bar widget here instead
                TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: const TextStyle(color: headerColor),
                prefixIcon: const Icon(
                  Icons.search,
                  color: headerColor,
                ),
                filled: true,
                fillColor: headerColor.withOpacity(0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Color(0xFFA89686)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: matches.length,
              itemBuilder: (context, index) {
                return GroupMatchCard(match: matches[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MatchUnavailableScreen extends StatelessWidget {
  const MatchUnavailableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build for MatchUnavailableScreen
    return const Text('MatchUnavailableScreen');
    // throw UnimplementedError();
  }
}

class GroupMatchCard extends StatelessWidget {
  final lynx_models.Match match;

  const GroupMatchCard({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => MatchesChatScreen(match: match),
        //   ),
        // );
      },
      child: ChatListItem(
        userIconUrl: 'http://www.gravatar.com/avatar/?d=identicon',
        groupName: match.matchGroup.name,
        messagePreview: 'Hello everyone!',
        time: '9:30 PM',
      ),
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
