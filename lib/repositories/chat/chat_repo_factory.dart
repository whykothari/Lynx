import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;

import '../../config/globals.dart' as globals;
import '/models/models.dart';
import 'firebase_chat_repo.dart';
import 'mock_chat_repo.dart';

abstract class ChatRepository {
  factory ChatRepository() {
    if (globals.useMockDb == true) {
      return MockChatRepo();
    } else {
      return FirebaseChatRepo();
    }
  }
  // Handling all chats
  Stream<Chat> getChat(String chatId);

  Stream<List<Chat>> getChats(String groupId);

  Future<void> addMessage(String chatId, chat_ui_types.Message message);
}
