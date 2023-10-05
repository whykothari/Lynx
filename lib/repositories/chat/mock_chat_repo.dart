import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;

import '/models/models.dart';
import 'chat_repo_factory.dart';

class MockChatRepo implements ChatRepository {
  final FakeFirebaseFirestore _firebaseFirestore = FakeFirebaseFirestore();

  // Handling all chats
  @override
  Stream<Chat> getChat(String chatId) {
    return _firebaseFirestore
        .collection('chats')
        .doc(chatId)
        .snapshots()
        .map((doc) {
      print(doc.data());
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

  Future<void> setupMockDatabase() async {
    await _firebaseFirestore.doc("chats/${"kxZRlnNjXvkkc8bplRwI"}").set({
      "memberGroupIds": ["3dmqnI0k9YTOUYqEOzrR"],
      "memberIds": ["QPym0607ClVekJn42rwbAktoJGF3"],
      "messages": [],
      "lastMessage": null,
      "timestamp": null,
    });

    await _firebaseFirestore.doc("chats/${"0wtCaMzkdC1eWwQMzBrI"}").set({
      "memberGroupIds": ["XXVho87rBhS5peZmj42g", "3dmqnI0k9YTOUYqEOzrR"],
      "memberIds": [
        "L4TCs4mz32d1xqYXC4z3FSE5KUz2",
        "QPym0607ClVekJn42rwbAktoJGF3"
      ],
      "messages": [
        {
          "author": {
            "firstName": "Yash",
            "id": "QPym0607ClVekJn42rwbAktoJGF3",
            "imageUrl":
                "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          },
          "createdAt": 1692576334009,
          "id": "9b6b89b9-43ec-4695-ace1-82460c712a55",
          "text": "hello",
          "type": "text"
        },
        {
          "author": {
            "firstName": "name3",
            "id": "L4TCs4mz32d1xqYXC4z3FSE5KUz2",
            "imageUrl": ""
          },
          "createdAt": 1692665413693,
          "id": "df470c7e-cc10-4d3f-bdd8-2c7ec3c24224",
          "text": "Hey yash",
          "type": "text"
        }
      ],
      "lastMessage": {
        "author": {
          "firstName": "name3",
          "id": "L4TCs4mz32d1xqYXC4z3FSE5KUz2",
          "imageUrl": ""
        },
        "createdAt": 1692665413693,
        "id": "df470c7e-cc10-4d3f-bdd8-2c7ec3c24224",
        "text": "Hey yash",
        "type": "text"
      },
      "timestamp": "2021-09-19T22:10:13.693Z",
    });

    await _firebaseFirestore.doc("chats/${"CnpYyJYdlCPvl7kJQ8DW"}").set({
      "memberGroupIds": ["VOo5ZgkacS5oJT1ZoLz9", "3dmqnI0k9YTOUYqEOzrR"],
      "memberIds": [
        "SzuElqCUpZWQrMT3p3xlifijgPC2",
        "QPym0607ClVekJn42rwbAktoJGF3"
      ],
      "messages": [
        {
          "author": {
            "firstName": "Yash",
            "id": "QPym0607ClVekJn42rwbAktoJGF3",
            "imageUrl":
                "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          },
          "createdAt": 1692665623415,
          "id": "9ad560f0-01f3-48c8-beb8-113718fe6f44",
          "text": "Hey",
          "type": "text"
        }
      ],
      "lastMessage": {
        "author": {
          "firstName": "Yash",
          "id": "QPym0607ClVekJn42rwbAktoJGF3",
          "imageUrl":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
        },
        "createdAt": 1692665623415,
        "id": "9ad560f0-01f3-48c8-beb8-113718fe6f44",
        "text": "Hey",
        "type": "text"
      },
      "timestamp": "2021-09-19T22:13:43.415Z",
    });

    await _firebaseFirestore.doc("chats/${"LIjgE2OBsQZihkClzNaL"}").set({
      "memberGroupIds": ["1i8IZv3oJh34IyVETCJV", "3dmqnI0k9YTOUYqEOzrR"],
      "memberIds": [
        "6KXNsijtHTMxhbyv1o00yXR3iQT2",
        "QPym0607ClVekJn42rwbAktoJGF3"
      ],
      "messages": [],
      "lastMessage": null,
      "timestamp": null,
    });
  }
}
