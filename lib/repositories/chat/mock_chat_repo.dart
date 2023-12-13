import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;

import '/models/models.dart';
import 'chat_repo_factory.dart';

class MockChatRepo implements ChatRepository {
  final FakeFirebaseFirestore _firebaseFirestore = FakeFirebaseFirestore();

  // Add a constructor here
  MockChatRepo() : super() {
    setupMockDatabase();
  }

  // Handling all chats
  @override
  Stream<Chat> getChat(String chatId) {
    return _firebaseFirestore
        .collection('chats')
        .doc(chatId)
        .snapshots()
        .map((doc) {
      // print(doc.data());
      return Chat.fromJson(
        doc.data() as Map<String, dynamic>,
        id: doc.id,
      );
    });
  }

  @override
  Stream<List<Chat>> getChats(String groupId) {
    // print(groupId);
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
    await _firebaseFirestore.doc("chats/${"chat1"}").set({
      "memberGroupIds": ["group1"],
      "memberIds": ["user1", "user2"],
      "messages": [],
      "lastMessage": null,
      "timestamp": null,
    });
    await _firebaseFirestore.doc("chats/${"chat2"}").set({
      "memberGroupIds": ["group2"],
      "memberIds": ["user3", "user4", "user5"],
      "messages": [],
      "lastMessage": null,
      "timestamp": null,
    });
    await _firebaseFirestore.doc("chats/${"chat3"}").set({
      "memberGroupIds": ["group3"],
      "memberIds": ["user6", "user7"],
      "messages": [],
      "lastMessage": null,
      "timestamp": null,
    });
    await _firebaseFirestore.doc("chats/${"chat4"}").set({
      "memberGroupIds": ["group4"],
      "memberIds": ["user8", "user9"],
      "messages": [],
      "lastMessage": null,
      "timestamp": null,
    });
    await _firebaseFirestore.doc("chats/${"chat5"}").set({
      "memberGroupIds": ["group5"],
      "memberIds": ["user10", "user11"],
      "messages": [],
      "lastMessage": null,
      "timestamp": null,
    });
    await _firebaseFirestore.doc("chats/${"chat6"}").set({
      "memberGroupIds": ["group6"],
      "memberIds": ["user12", "user13"],
      "messages": [],
      "lastMessage": null,
      "timestamp": null,
    });
    await _firebaseFirestore.doc("chats/${"chat7"}").set({
      "memberGroupIds": ["group7"],
      "memberIds": ["user14", "user15"],
      "messages": [],
      "lastMessage": null,
      "timestamp": null,
    });
    await _firebaseFirestore.doc("chats/${"chat8"}").set({
      "memberGroupIds": ["group8"],
      "memberIds": ["user16", "user17", "user18", "user19"],
      "messages": [],
      "lastMessage": null,
      "timestamp": null,
    });

    await _firebaseFirestore.doc("chats/${"chat12"}").set({
      "memberGroupIds": ["group1", "group2"],
      "memberIds": [
        "user1",
        "user2",
        "user3",
        "user4",
        "user5",
      ],
      "messages": [
        {
          "author": {
            "firstName": "Name1",
            "id": "user1",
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
            "firstName": "Name3",
            "id": "user3",
            "imageUrl":
                "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          },
          "createdAt": 1692665413693,
          "id": "df470c7e-cc10-4d3f-bdd8-2c7ec3c24224",
          "text": "Hey name1",
          "type": "text"
        }
      ],
      "lastMessage": {
        "author": {
          "firstName": "Name3",
          "id": "user3",
          "imageUrl":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
        },
        "createdAt": 1692665413693,
        "id": "df470c7e-cc10-4d3f-bdd8-2c7ec3c24224",
        "text": "Hello name1",
        "type": "text"
      },
      "timestamp": "2021-09-19T22:10:13.693Z",
    });

    await _firebaseFirestore.doc("chats/${"chat13"}").set({
      "memberGroupIds": ["group1", "group3"],
      "memberIds": [
        "user1",
        "user2",
        "user6",
        "user7",
      ],
      "messages": [
        {
          "author": {
            "firstName": "Name1",
            "id": "user1",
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
          "firstName": "Name1",
          "id": "user1",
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
    return;
  }
}
