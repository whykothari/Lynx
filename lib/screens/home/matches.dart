import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/repositories/repositories.dart';
import 'package:lynx/widgets/match_chats/chat_list_item.dart';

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
    const headerColor = Color(0xFFA89686);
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: const [
                    Text(
                      '...',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 58,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const Align(
                  alignment: Alignment(0, 0.6),
                  child: Text(
                    'Chat',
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
            child: TextField(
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
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                ChatListItem(
                  userIconUrl: '',
                  groupName: 'Group 1',
                  messagePreview: 'Hello everyone!',
                  time: '9:30 PM',
                ),
                ChatListItem(
                  userIconUrl: '',
                  groupName: 'Group 2',
                  messagePreview: 'What are your plans for the weekend?',
                  time: '7:13 PM',
                ),
                ChatListItem(
                  userIconUrl: '',
                  groupName: 'Group 3',
                  messagePreview: 'What are your doing for the Fourth?',
                  time: '2:32 PM',
                ),
                ChatListItem(
                  userIconUrl: '',
                  groupName: 'Group 4',
                  messagePreview: 'Hey you want to grab breakfast with us?',
                  time: '11:20 AM',
                ),
                ChatListItem(
                  userIconUrl: '',
                  groupName: 'Group 5',
                  messagePreview: 'What are your plans for the weekend?',
                  time: '06:45 AM',
                ),
                ChatListItem(
                  userIconUrl: '',
                  groupName: 'Group 6',
                  messagePreview: 'What are your plans for the weekend?',
                  time: 'Yesterday',
                ),
                ChatListItem(
                  userIconUrl: '',
                  groupName: 'Group 7',
                  messagePreview: 'What are your plans for tonight?',
                  time: 'Yesterday',
                ),
                ChatListItem(
                  userIconUrl: '',
                  groupName: 'Group 8',
                  messagePreview: 'Do not forget about the meeting tomorrow.',
                  time: '2d ago',
                ),
              ],
            ),
          ),
        ],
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


