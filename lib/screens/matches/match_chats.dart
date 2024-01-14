import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart' as chat_ui;
import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart' as lynx_models;

class MatchesChatScreen extends StatelessWidget {
  final lynx_models.Match match;
  final Function(bool) switchScreenCallback;
  const MatchesChatScreen(
      {super.key, required this.match, required this.switchScreenCallback});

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
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        final profile = BlocProvider.of<ProfileBloc>(context).state;
        if (state is ChatLoaded && profile is ProfileLoaded) {
          final user = profile.user.toChatUser();
          return Scaffold(
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(kToolbarHeight),
              child: Container(
                decoration: const BoxDecoration(
                  // color: Color(0xFFA89686),
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.black, // Color of the bottom border
                      // width: 2.0, // Thickness of the border
                    ),
                  ),
                ),
                child: AppBar(
                  // toolbarHeight: 10.h,
                  centerTitle: true,
                  automaticallyImplyLeading: true,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    color: Colors.black,
                    onPressed: () {
                      switchScreenCallback(true);
                    },
                  ),
                  title: Text(
                    match.matchGroup.name.isEmpty
                        ? match.matchGroup.location ?? 'Lynx Tonight?'
                        : match.matchGroup.name,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 30,
                      // fontWeight: FontWeight.bold,
                    ),
                  ),
                  actions: <Widget>[
                    IconButton(
                      icon: const Icon(Icons.menu),
                      color: Colors.black,
                      onPressed: () {
                        // Handle the menu button action
                      },
                    ),
                  ],
                  backgroundColor: const Color(0xFFD7CCB5),
                ),
              ),
            ),
            body:
                // Column(
                //   children: [
                // Container(
                //   height: 13.h,
                //   color: headerColor,
                //   padding: const EdgeInsets.symmetric(horizontal: 16),
                //   child: Stack(
                //     alignment: Alignment.center,
                //     children: [
                //       // TODO: Use hamburger icon button instead
                //       const Row(
                //         mainAxisAlignment: MainAxisAlignment.end,
                //         children: [
                //           Text(
                //             '...',
                //             style: TextStyle(
                //               color: Colors.white,
                //               fontSize: 40,
                //               fontWeight: FontWeight.bold,
                //             ),
                //           ),
                //         ],
                //       ),
                //       Align(
                //         alignment: const Alignment(0, 0.6),
                //         child: Text(
                //           match.matchGroup.name,
                //           style: const TextStyle(
                //             color: Colors.white,
                //             fontSize: 38.85,
                //             fontWeight: FontWeight.bold,
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                chat_ui.Chat(
              theme: chat_ui.DefaultChatTheme(
                primaryColor: const Color(0xFFD7CCB5),
                secondaryColor: const Color(0xFFD7CCB5),
                sendButtonIcon: const Icon(
                  Icons.send,
                  color: Colors.black,
                ),
                inputTextStyle: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontStyle: FontStyle.normal,
                ),
                inputBackgroundColor: Colors.white,
                inputPadding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                inputMargin: const EdgeInsets.fromLTRB(10, 0, 10, 5),
                inputContainerDecoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(35),
                  ),
                  border:
                      Border.all(color: const Color(0xFFD7CCB5), width: 2.5),
                ),
                inputBorderRadius: BorderRadius.circular(35),
                messageInsetsHorizontal: 20,
                messageInsetsVertical: 10,
                inputTextColor: Colors.black,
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
            // ],
            // ),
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
