import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart' as lynx_models;
import 'package:lynx/repositories/database_repository.dart';
import 'package:lynx/screens/matches/match_list.dart';

import 'match_chats.dart';

class MatchesChatListHolderScreen extends StatefulWidget {
  final MatchLoaded state;
  const MatchesChatListHolderScreen({super.key, required this.state});

  @override
  State<MatchesChatListHolderScreen> createState() =>
      _MatchesChatListHolderScreenState();
}

class _MatchesChatListHolderScreenState
    extends State<MatchesChatListHolderScreen> {
  bool _isListScreen = true;
  late lynx_models.Match _selectedMatch;

  void switchScreen(bool isListScreen) {
    setState(() {
      _isListScreen = isListScreen;
    });
  }

  void selectMatchChat(lynx_models.Match match) {
    setState(() {
      _selectedMatch = match;
    });
  }

  @override
  Widget build(BuildContext context) {
    const headerColor = Color(0xFFA89686);
    return _isListScreen
        ? MatchListScreen(
            state: widget.state,
            switchScreen: switchScreen,
            selectMatchChat: selectMatchChat,
          )
        : BlocProvider<ChatBloc>(
            create: (context) => ChatBloc(
              databaseRepository: context.read<DatabaseRepository>(),
            )..add(LoadChat(_selectedMatch.chatId)),
            child: MatchesChatScreen(match: _selectedMatch),
          );
  }
}
