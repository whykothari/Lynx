import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart' as chat_ui;
import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;

import '../../../blocs/blocs.dart';

class GroupChatScreen extends StatelessWidget {
  const GroupChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final margin = MediaQuery.of(context).size.height / 50;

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
        if (state is ChatLoaded) {
          final user =
              (BlocProvider.of<ProfileBloc>(context).state as ProfileLoaded)
                  .user
                  .toChatUser();

          return chat_ui.Chat(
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
