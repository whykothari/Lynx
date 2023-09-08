// import 'package:rxdart/rxdart.dart';
// import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;

import '/models/models.dart';
import 'chat_repo_factory.dart';

class FirebaseChatRepo implements ChatRepository {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
// Handling all chats
  @override
  Stream<Chat> getChat(String chatId) {
    return _firebaseFirestore
        .collection('chats')
        .doc(chatId)
        .snapshots()
        .map((doc) {
      return Chat.fromJson(
        doc.data() as Map<String, dynamic>,
        id: doc.id,
      );
    });
  }

  @override
  Stream<List<Chat>> getChats(String groupId) {
    return _firebaseFirestore
        .collection('chats')
        .where('memberGroupIds', arrayContains: groupId)
        .snapshots()
        .map((snap) {
      return snap.docs
          .map((doc) => Chat.fromJson(doc.data(), id: doc.id))
          .toList();
    });
  }

  @override
  Future<void> addMessage(String chatId, chat_ui_types.Message message) {
    return _firebaseFirestore.collection('chats').doc(chatId).update({
      'messages': FieldValue.arrayUnion(
        [message.toJson()],
      ),
      'lastMessage': message.toJson(),
      'timestamp': DateTime.now().toIso8601String(),
    });
  }
}
