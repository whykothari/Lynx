import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

import '/models/models.dart';
import 'group_repo_factory.dart';

class MockGroupRepo implements GroupRepository {
  final FakeFirebaseFirestore _firebaseFirestore = FakeFirebaseFirestore();
  // Handling all groups
  @override
  Stream<Group> getGroup(String groupId) {
    return _firebaseFirestore
        .collection('groups')
        .doc(groupId)
        .snapshots()
        .map((snap) => Group.fromSnapshot(snap));
  }

  @override
  Stream<List<Group>> getGroups(Group group) {
    return _firebaseFirestore.collection('groups').snapshots().map(
        (snaps) => snaps.docs.map((doc) => Group.fromSnapshot(doc)).toList());
  }

  @override
  Future<List<String>> createGroup(Group group) async {
    // Create a document in the chat collection to store the messages.
    String chatId = await _firebaseFirestore.collection('chats').add({
      'memberGroupIds': ([group.id]).toList(),
      'memberIds': group.members!.map((e) => e["id"]).toList(),
      'messages': [],
    }).then((value) => value.id);
    group = group.copyWith(chatId: chatId);
    print(group);
    var addedGroup =
        await _firebaseFirestore.collection('groups').add(group.toMap());
    print(addedGroup);
    for (Map<String, dynamic> user in group.members!) {
      await _firebaseFirestore.collection('users').doc(user["id"]).update({
        'groupId': addedGroup.id
        //'groupIds': FieldValue.arrayUnion([addedGroup.id])
      });
    }
    return [addedGroup.id, chatId];
  }

  @override
  Future<void> updateGroup(Group group) async {
    return _firebaseFirestore
        .collection('groups')
        .doc(group.id)
        .update(group.toMap())
        .then(
          (value) => print('Group document updated.'),
        );
  }

  @override
  Future<void> addMemberToGroup(User user, Group group, String chatId) async {
    await _firebaseFirestore.collection('groups').doc(group.id).update({
      'members': FieldValue.arrayUnion([user.userCard()])
    });
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayUnion([group.id])
    });
    // Update the chat document
    await _firebaseFirestore.collection('chats').doc(chatId).update({
      'memberIds': FieldValue.arrayUnion([user.id])
    });
    // Update the chat document of all matched groups
    for (Map<String, dynamic> matchedGroup in group.matches!) {
      await _firebaseFirestore
          .collection('chats')
          .doc(matchedGroup['chatId'])
          .update({
        'memberIds': FieldValue.arrayUnion([user.id])
      });
    }
  }

  @override
  Future<void> removeMemberFromGroup(
      User user, Group group, String chatId) async {
    await _firebaseFirestore.collection('groups').doc(group.id).update({
      'members': FieldValue.arrayRemove([user.userCard()])
    });
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayRemove([group.id])
    });
    // Update the chat document
    await _firebaseFirestore.collection('chats').doc(chatId).update({
      'memberIds': FieldValue.arrayRemove([user.id])
    });
    // Update the chat document of all matches
    for (Map<String, dynamic> matchedGroup in group.matches!) {
      await _firebaseFirestore
          .collection('chats')
          .doc(matchedGroup['chatId'])
          .update({
        'memberIds': FieldValue.arrayRemove([user.id])
      });
    }
  }

  @override
  Future<void> deleteGroup(Group group) async {
    for (Map<String, dynamic> user in group.members!) {
      await _firebaseFirestore.collection('users').doc(user["id"]).update({
        'groupId': null,
      });
    }
    // Delete the chat document
    await _firebaseFirestore.collection('chats').doc(group.chatId).delete();
    // Update the chat document of all matched groups
    for (Map<String, dynamic> matchedGroup in group.matches!) {
      await _firebaseFirestore
          .collection('chats')
          .doc(matchedGroup['chatId'])
          .delete();
    }
    // Delete the group document
    await _firebaseFirestore.collection('groups').doc(group.id).delete();
  }

  Future<void> setupMockDatabase() async {
    await _firebaseFirestore
        .doc("users/${"QPym0607ClVekJn42rwbAktoJGF3"}")
        .set({
      "additionalPictures": [],
      "age": 0,
      "ageRangePreference": [],
      "birthday": "05092023",
      "distancePreference": 0,
      "gender": "m",
      "genderPreference": [],
      "groupId": "3dmqnI0k9YTOUYqEOzrR",
      "hometown": "",
      "location": "Boston",
      "interests": [],
      "name": "Yash",
      "occupation": "Lynx CTO",
      "phoneNumber": "+15555550100",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });

    await _firebaseFirestore.doc("groups/${"3dmqnI0k9YTOUYqEOzrR"}").set({
      "ageRangePreference": [],
      "chatId": "kxZRlnNjXvkkc8bplRwI",
      "distancePreference": 0,
      "genderPreference": [],
      "interests": [],
      "matches": [
        {
          "chatId": "0wtCaMzkdC1eWwQMzBrI",
          "matchId": "XXVho87rBhS5peZmj42g",
        },
        {
          "chatId": "CnpYyJYdlCPvl7kJQ8DW",
          "matchId": "VOo5ZgkacS5oJT1ZoLz9",
        },
        {
          "chatId": "LIjgE2OBsQZihkClzNaL",
          "matchId": "1i8IZv3oJh34IyVETCJV",
        },
      ],
      "members": [
        {
          "age": 0,
          "id": "QPym0607ClVekJn42rwbAktoJGF3",
          "name": "Yash",
          "occupation": "Lynx CTO",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "sex": "Man"
        },
      ],
      "name": "Group 1",
      "pictures": [],
      "swipeLeft": [],
      "swipeRight": [
        "XXVho87rBhS5peZmj42g",
        "VOo5ZgkacS5oJT1ZoLz9",
        "1i8IZv3oJh34IyVETCJV"
      ]
    });

    await _firebaseFirestore.doc("chats/${"kxZRlnNjXvkkc8bplRwI"}").set({
      "memberGroupIds": [""],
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

    await _firebaseFirestore.doc("groups/${"XXVho87rBhS5peZmj42g"}").set({
      "ageRangePreference": [],
      "chatId": "7Ov8BC37uwaL1Gs6tZBd",
      "distancePreference": 0,
      "genderPreference": [],
      "interests": [],
      "matches": [
        {
          "chatId": "VuF9di5HHaxbJSIcAE8K",
          "matchId": "VOo5ZgkacS5oJT1ZoLz9",
        },
        {
          "chatId": "CRrccm5WdezKKzbX3jO5",
          "matchId": "1i8IZv3oJh34IyVETCJV",
        },
        {
          "chatId": "0wtCaMzkdC1eWwQMzBrI",
          "matchId": "3dmqnI0k9YTOUYqEOzrR",
        },
      ],
      "members": [
        {
          "age": 0,
          "id": "L4TCs4mz32d1xqYXC4z3FSE5KUz2",
          "name": "name3",
          "occupation": "",
          "profilePicture": "",
          "school": "school",
          "sex": "m"
        },
      ],
      "name": "Group 2",
      "pictures": [],
      "swipeLeft": [],
      "swipeRight": [
        "VOo5ZgkacS5oJT1ZoLz9",
        "1i8IZv3oJh34IyVETCJV",
        "3dmqnI0k9YTOUYqEOzrR"
      ]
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

    await _firebaseFirestore.doc("groups/${"VOo5ZgkacS5oJT1ZoLz9"}").set({
      "ageRangePreference": [],
      "chatId": "lX95nOlSiZMzAHPAUjU0",
      "distancePreference": 0,
      "genderPreference": [],
      "interests": [],
      "matches": [
        {
          "chatId": "xb8bfA3wbCTSjTLFlREP",
          "matchId": "1i8IZv3oJh34IyVETCJV",
        },
        {
          "chatId": "VuF9di5HHaxbJSIcAE8K",
          "matchId": "XXVho87rBhS5peZmj42g",
        },
        {
          "chatId": "CnpYyJYdlCPvl7kJQ8DW",
          "matchId": "3dmqnI0k9YTOUYqEOzrR",
        },
      ],
      "members": [
        {
          "age": 0,
          "id": "SzuElqCUpZWQrMT3p3xlifijgPC2",
          "name": "Davide",
          "occupation": "",
          "profilePicture": "",
          "school": "school",
          "sex": "m"
        },
      ],
      "name": "Group 3",
      "pictures": [],
      "swipeLeft": [],
      "swipeRight": [
        "XXVho87rBhS5peZmj42g",
        "1i8IZv3oJh34IyVETCJV",
        "3dmqnI0k9YTOUYqEOzrR"
      ]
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

    await _firebaseFirestore.doc("groups/${"1i8IZv3oJh34IyVETCJV"}").set({
      "ageRangePreference": [],
      "chatId": "ZIPQtq27wVWkIHgEojX1",
      "distancePreference": 0,
      "genderPreference": [],
      "interests": [],
      "matches": [
        {
          "chatId": "xb8bfA3wbCTSjTLFlREP",
          "matchId": "VOo5ZgkacS5oJT1ZoLz9",
        },
        {
          "chatId": "CRrccm5WdezKKzbX3jO5",
          "matchId": "XXVho87rBhS5peZmj42g",
        },
        {
          "chatId": "LIjgE2OBsQZihkClzNaL",
          "matchId": "3dmqnI0k9YTOUYqEOzrR",
        },
      ],
      "members": [
        {
          "age": 0,
          "id": "6KXNsijtHTMxhbyv1o00yXR3iQT2",
          "name": "name2",
          "occupation": "",
          "profilePicture": "",
          "school": "school",
          "sex": "m"
        },
      ],
      "name": "Group 4",
      "pictures": [],
      "swipeLeft": [],
      "swipeRight": [
        "XXVho87rBhS5peZmj42g",
        "VOo5ZgkacS5oJT1ZoLz9",
        "3dmqnI0k9YTOUYqEOzrR"
      ]
    });
    return;
  }
}
