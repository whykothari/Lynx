import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart' as chat_ui;
import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;
import 'package:lynx/widgets/widgets.dart';

import '../../../blocs/blocs.dart';

class GroupChatScreen extends StatelessWidget {
  const GroupChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChatBloc, ChatState>(
      listener: (context, state) {
        if (state is ChatDeleted) {
          Navigator.pop(context);
        }
      },
      builder: (context, state) {
        if (state is ChatLoading) {
          return LoadingWidget.black;
        }
        final profile = BlocProvider.of<ProfileBloc>(context).state;
        if (state is ChatLoaded && profile is ProfileLoaded) {
          final user = profile.user.toChatUser();

          return Container(
            color: Colors.black,
            child: chat_ui.Chat(
              theme: chat_ui.DefaultChatTheme(
                backgroundColor: Colors.black,
                primaryColor: const Color(0xFFD7CCB5),
                secondaryColor: const Color(0xFFD7CCB5),
                sendButtonIcon: const Icon(
                  Icons.send,
                  color: Color(0xFFD7CCB5),
                ),
                inputTextStyle: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontStyle: FontStyle.normal,
                ),
                inputBackgroundColor: Colors.black,
                inputPadding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                inputMargin: const EdgeInsets.fromLTRB(10, 0, 10, 5),
                inputContainerDecoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(35),
                  ),
                  border: Border.all(color: const Color(0xFFD7CCB5), width: 2),
                ),
                messageInsetsHorizontal: 20,
                messageInsetsVertical: 10,
                inputTextColor: Colors.white,
                userAvatarNameColors: const [
                  Colors.black,
                ],
                userNameTextStyle: const TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  // fontWeight: FontWeight.bold,
                ),
                receivedMessageBodyTextStyle: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontStyle: FontStyle.normal,
                ),
                sentMessageBodyTextStyle: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontStyle: FontStyle.normal,
                ),
              ),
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
