import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart' as chat_ui;
import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart' as lynx_models;
import 'package:lynx/widgets/widgets.dart';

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
          return LoadingWidget.black;
        }
        final profile = BlocProvider.of<ProfileBloc>(context).state;
        if (state is ChatLoaded && profile is ProfileLoaded) {
          final user = profile.user.toChatUser();
          return Scaffold(
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(kToolbarHeight),
              child: Container(
                decoration: const BoxDecoration(
                  // color: Color(0xFFD7CCB5),
                  border: Border(
                    bottom: BorderSide(
                      color: Color(0xFFD7CCB5), // Color of the bottom border
                      // width: 2.0, // Thickness of the border
                    ),
                  ),
                ),
                child: AppBar(
                  // toolbarHeight: 10.h,
                  centerTitle: true,
                  automaticallyImplyLeading: true,
                  backgroundColor: const Color(0xFFD7CCB5),
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    color: Colors.black,
                    onPressed: () {
                      switchScreenCallback(true);
                    },
                  ),
                  title: Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        // backgroundColor: const Color(0xFFD7CCB5),
                        backgroundImage: NetworkImage(
                          match.matchGroup.members[0]['profilePicture']
                                  .toString()
                                  .isEmpty
                              ? 'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA..'
                              : match.matchGroup.members[0]['profilePicture'],
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        match.matchGroup.name.isNotEmpty
                            ? match.matchGroup.name
                            : match.matchGroup.members.length == 1
                                ? match.matchGroup.members[0]['name']
                                : match.matchGroup.members[0]['name'] +
                                    ' & ' +
                                    match.matchGroup.members[1]['name'],
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 30,
                          // fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            body: chat_ui.Chat(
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
