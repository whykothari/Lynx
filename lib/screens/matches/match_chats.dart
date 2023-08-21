import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart' as chat_ui;
import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart' as lynx_models;
import 'package:lynx/repositories/repositories.dart';

class MatchesChatScreen extends StatelessWidget {
  final lynx_models.Match match;
  const MatchesChatScreen({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    const headerColor = Color(0xFFA89686);
    return BlocConsumer<ChatBloc, ChatState>(
      listener: (context, state) {
        if (state is ChatDeleted) {
          Navigator.pop(context);
        }
      },
      builder: (context, state) {
        if (state is ChatLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        final profile = BlocProvider.of<ProfileBloc>(context).state;
        if (state is ChatLoaded && profile is ProfileLoaded) {
          final user = profile.user.toChatUser();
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
                      Align(
                        alignment: const Alignment(0, 0.6),
                        child: Text(
                          match.matchGroup.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 38.85,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.77,
                  child: chat_ui.Chat(
                    theme: const chat_ui.DefaultChatTheme(
                        inputBackgroundColor: Color(0xFFA89686)),
                    // TODO: Convert our message to chat_ui_messages
                    messages: state.chat.messages,
                    // onAttachmentPressed: _handleAttachmentPressed,
                    // onPreviewDataFetched: _handlePreviewDataFetched,
                    onSendPressed: (chat_ui_types.PartialText message) =>
                        context.read<ChatBloc>().add(
                              AddMessage(
                                user: user,
                                message: message.text,
                              ),
                            ),
                    showUserAvatars: true,
                    showUserNames: true,
                    user: user,
                  ),
                ),
              ],
            ),
          );
        }
        if (state is ChatDeleted) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'The chat has been deleted.',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            ),
          );
        } else {
          return const Text('Something went wrong.');
        }
      },
    );
  }
}
