// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
// import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;
// import 'package:rxdart/rxdart.dart';

// import '/models/models.dart';
// import '/repositories/repositories.dart';

// class MockDatabaseRepo implements DatabaseRepository {
//   final FakeFirebaseFirestore _firebaseFirestore = FakeFirebaseFirestore();

//   @override
//   Stream<User> getUser(String userId) {
//     return _firebaseFirestore
//         .collection('users')
//         .doc(userId)
//         .snapshots()
//         .map((snap) => User.fromSnapshot(snap));
//   }

//   @override
//   Future<void> createUser(User user) async {
//     await _firebaseFirestore.collection('users').doc(user.id).set(user.toMap());
//   }

//   @override
//   Future<bool> checkIfUserRegistered(String uid) async {
//     print("User reg check ID: $uid");

//     // Added here as workaround
//     await setupMockDatabase();

//     bool isRegistered = false;
//     await _firebaseFirestore.collection('users').doc(uid).get().then((value) {
//       if (value.exists) {
//         isRegistered = true;
//       }
//     });
//     return isRegistered;
//   }

//   @override
//   Future<String?> getUserIdByPhoneNumber(String phoneNumber) async {
//     String? userId;
//     await _firebaseFirestore
//         .collection('users')
//         .where('phoneNumber', isEqualTo: phoneNumber)
//         .get()
//         .then((value) {
//       if (value.docs.isNotEmpty) {
//         userId = value.docs.first.id;
//       }
//     });
//     return userId;
//   }

//   @override
//   Future<User?> getUserByPhoneNumber(String phoneNumber) async {
//     User? user;
//     await _firebaseFirestore
//         .collection('users')
//         .where('phoneNumber', isEqualTo: "+1$phoneNumber")
//         .get()
//         .then((value) {
//       if (value.docs.isNotEmpty) {
//         user = User.fromSnapshot(value.docs.first);
//       }
//     });
//     return user;
//   }

//   @override
//   Future<void> updateUser(User user) async {
//     return _firebaseFirestore
//         .collection('users')
//         .doc(user.id)
//         .update(user.toMap())
//         .then(
//           (value) => print('User document updated.'),
//         );
//   }

//   @override
//   Future<void> updateUserPictures(User user, String imageName) async {
//     String downloadUrl =
//         await StorageRepository().getDownloadURL(user, imageName);

//     return _firebaseFirestore.collection('users').doc(user.id).update({
//       'imageUrls': FieldValue.arrayUnion([downloadUrl])
//     });
//   }

//   // Handling all chats
//   @override
//   Stream<Chat> getChat(String chatId) {
//     return _firebaseFirestore
//         .collection('chats')
//         .doc(chatId)
//         .snapshots()
//         .map((doc) {
//       print(doc.data());
//       return Chat.fromJson(
//         doc.data() as Map<String, dynamic>,
//         id: doc.id,
//       );
//     });
//   }

//   @override
//   Stream<List<Chat>> getChats(String groupId) {
//     return _firebaseFirestore
//         .collection('chats')
//         .where('memberGroupIds', arrayContains: groupId)
//         .snapshots()
//         .map((snap) {
//       return snap.docs
//           .map((doc) => Chat.fromJson(doc.data(), id: doc.id))
//           .toList();
//     });
//   }

//   @override
//   Future<void> addMessage(String chatId, chat_ui_types.Message message) {
//     return _firebaseFirestore.collection('chats').doc(chatId).update({
//       'messages': FieldValue.arrayUnion(
//         [message.toJson()],
//       ),
//       'lastMessage': message.toJson(),
//       'timestamp': DateTime.now().toIso8601String(),
//     });
//   }

//   // Handling all groups
//   @override
//   Stream<Group> getGroup(String groupId) {
//     return _firebaseFirestore
//         .collection('groups')
//         .doc(groupId)
//         .snapshots()
//         .map((snap) => Group.fromSnapshot(snap));
//   }

//   @override
//   Stream<List<Group>> getGroups(Group group) {
//     return _firebaseFirestore.collection('groups').snapshots().map(
//         (snaps) => snaps.docs.map((doc) => Group.fromSnapshot(doc)).toList());
//   }

//   @override
//   Future<List<String>> createGroup(Group group) async {
//     // Create a document in the chat collection to store the messages.
//     String chatId = await _firebaseFirestore.collection('chats').add({
//       'memberGroupIds': ([group.id]).toList(),
//       'memberIds': group.members!.map((e) => e["id"]).toList(),
//       'messages': [],
//     }).then((value) => value.id);
//     group = group.copyWith(chatId: chatId);
//     print(group);
//     var addedGroup =
//         await _firebaseFirestore.collection('groups').add(group.toMap());
//     print(addedGroup);
//     for (Map<String, dynamic> user in group.members!) {
//       await _firebaseFirestore.collection('users').doc(user["id"]).update({
//         'groupId': addedGroup.id
//         //'groupIds': FieldValue.arrayUnion([addedGroup.id])
//       });
//     }
//     return [addedGroup.id, chatId];
//   }

//   @override
//   Future<void> updateGroup(Group group) async {
//     return _firebaseFirestore
//         .collection('groups')
//         .doc(group.id)
//         .update(group.toMap())
//         .then(
//           (value) => print('Group document updated.'),
//         );
//   }

//   @override
//   Future<void> addMemberToGroup(User user, Group group, String chatId) async {
//     await _firebaseFirestore.collection('groups').doc(group.id).update({
//       'members': FieldValue.arrayUnion([user.userCard()])
//     });
//     await _firebaseFirestore.collection('users').doc(user.id).update({
//       'groupIds': FieldValue.arrayUnion([group.id])
//     });
//     // Update the chat document
//     await _firebaseFirestore.collection('chats').doc(chatId).update({
//       'memberIds': FieldValue.arrayUnion([user.id])
//     });
//     // Update the chat document of all matched groups
//     for (Map<String, dynamic> matchedGroup in group.matches!) {
//       await _firebaseFirestore
//           .collection('chats')
//           .doc(matchedGroup['chatId'])
//           .update({
//         'memberIds': FieldValue.arrayUnion([user.id])
//       });
//     }
//   }

//   @override
//   Future<void> removeMemberFromGroup(
//       User user, Group group, String chatId) async {
//     await _firebaseFirestore.collection('groups').doc(group.id).update({
//       'members': FieldValue.arrayRemove([user.userCard()])
//     });
//     await _firebaseFirestore.collection('users').doc(user.id).update({
//       'groupIds': FieldValue.arrayRemove([group.id])
//     });
//     // Update the chat document
//     await _firebaseFirestore.collection('chats').doc(chatId).update({
//       'memberIds': FieldValue.arrayRemove([user.id])
//     });
//     // Update the chat document of all matches
//     for (Map<String, dynamic> matchedGroup in group.matches!) {
//       await _firebaseFirestore
//           .collection('chats')
//           .doc(matchedGroup['chatId'])
//           .update({
//         'memberIds': FieldValue.arrayRemove([user.id])
//       });
//     }
//   }

//   @override
//   Future<void> deleteGroup(Group group) async {
//     for (Map<String, dynamic> user in group.members!) {
//       await _firebaseFirestore.collection('users').doc(user["id"]).update({
//         'groupId': null,
//       });
//     }
//     // Delete the chat document
//     await _firebaseFirestore.collection('chats').doc(group.chatId).delete();
//     // Update the chat document of all matched groups
//     for (Map<String, dynamic> matchedGroup in group.matches!) {
//       await _firebaseFirestore
//           .collection('chats')
//           .doc(matchedGroup['chatId'])
//           .delete();
//     }
//     // Delete the group document
//     await _firebaseFirestore.collection('groups').doc(group.id).delete();
//   }

// // Swiping logics for groups
//   @override
//   Stream<List<Group>> getGroupsToSwipe(Group group) {
//     return Rx.combineLatest2(
//       getGroup(group.id!),
//       getGroups(group),
//       (
//         Group currentGroup,
//         List<Group> groups,
//       ) {
//         return groups.where(
//           (group) {
//             bool isCurrentGroup = group.id == currentGroup.id;
//             bool wasSwipedLeft = currentGroup.swipeLeft!.contains(group.id);
//             bool wasSwipedRight = currentGroup.swipeRight!.contains(group.id);
//             bool isMatch =
//                 currentGroup.matches!.any((map) => map.containsKey(group.id));

//             // bool isWithinAgeRange =
//             //     user.age >= currentGroup.ageRangePreference![0] &&
//             //         user.age <= currentGroup.ageRangePreference![1];

//             // bool isWithinDistance = _getDistance(currentGroup, user) <=
//             //     currentGroup.distancePreference;

//             if (isCurrentGroup) return false;
//             if (wasSwipedLeft) return false;
//             if (wasSwipedRight) return false;
//             if (isMatch) return false;
//             // if (!isWithinAgeRange) return false;
//             // if (!isWithinDistance) return false;
//             return true;
//           },
//         ).toList();
//       },
//     );
//   }

//   @override
//   Future<void> updateGroupSwipe(
//     String groupId,
//     String matchId,
//     bool isSwipeRight,
//   ) async {
//     if (isSwipeRight) {
//       await _firebaseFirestore.collection('groups').doc(groupId).update({
//         'swipeRight': FieldValue.arrayUnion([matchId])
//       });
//     } else {
//       await _firebaseFirestore.collection('groups').doc(groupId).update({
//         'swipeLeft': FieldValue.arrayUnion([matchId])
//       });
//     }
//   }

//   @override
//   Future<void> updateGroupMatch(
//     Group group,
//     Group matchGroup,
//   ) async {
//     // Create a document in the chat collection to store the messages.
//     String chatId = await _firebaseFirestore.collection('chats').add({
//       'memberGroupIds': [group.id, matchGroup.id],
//       // Union of member ids from group and matchGroup
//       'memberIds': group.members!.map((e) => e["id"]).toList() +
//           matchGroup.members!.map((e) => e["id"]).toList(),
//       'messages': [],
//     }).then((value) => value.id);

//     // Add the match into the current group document.
//     await _firebaseFirestore.collection('groups').doc(group.id).update({
//       'matches': FieldValue.arrayUnion([
//         {
//           'matchId': matchGroup.id,
//           'chatId': chatId,
//         }
//       ])
//     });
//     // Add the match into the other group document.
//     await _firebaseFirestore.collection('groups').doc(matchGroup.id).update({
//       'matches': FieldValue.arrayUnion([
//         {
//           'matchId': group.id,
//           'chatId': chatId,
//         }
//       ])
//     });
//   }

//   @override
//   Stream<List<Match>> getMatches(Group group) {
//     return Rx.combineLatest3(
//       getGroup(group.id!),
//       getChats(group.id!),
//       getGroups(group),
//       (
//         Group group,
//         List<Chat> groupChats,
//         List<Group> otherGroups,
//       ) {
//         return otherGroups.where(
//           (otherGroup) {
//             List<String> matches = group.matches!
//                 .map((match) => match['matchId'] as String)
//                 .toList();
//             return matches.contains(otherGroup.id);
//           },
//         ).map(
//           (matchGroup) {
//             Chat chat = groupChats.where(
//               (chat) {
//                 return chat.memberGroupIds.contains(matchGroup.id) &
//                     chat.memberGroupIds.contains(group.id);
//               },
//             ).first;

//             return Match(
//               groupId: group.id!,
//               matchGroup: matchGroup,
//               chat: chat,
//             );
//           },
//         ).toList();
//       },
//     );
//   }

//   @override
//   Future<void> deleteMatch(
//       String chatId, String groupId, String matchGroupId) async {
//     // Remove the match from the user document
//     await _firebaseFirestore.collection('groups').doc(groupId).update({
//       'matches': FieldValue.arrayRemove([
//         {'matchId': matchGroupId, 'chatId': chatId}
//       ])
//     });
//     // Remove the match from the user document
//     await _firebaseFirestore.collection('groups').doc(matchGroupId).update({
//       'matches': FieldValue.arrayRemove([
//         {'matchId': groupId, 'chatId': chatId}
//       ])
//     });
//     // Delete the chat document
//     await _firebaseFirestore.collection('chats').doc(chatId).delete();
//   }

//   Future<void> setupMockDatabase() async {
//     await _firebaseFirestore
//         .doc("users/${"QPym0607ClVekJn42rwbAktoJGF3"}")
//         .set({
//       "additionalPictures": [],
//       "age": 0,
//       "ageRangePreference": [],
//       "birthday": "05092023",
//       "distancePreference": 0,
//       "gender": "m",
//       "genderPreference": [],
//       "groupId": "3dmqnI0k9YTOUYqEOzrR",
//       "hometown": "",
//       "location": "Boston",
//       "interests": [],
//       "name": "Yash",
//       "occupation": "Lynx CTO",
//       "phoneNumber": "+15555550100",
//       "profilePicture":
//           "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
//       "school": "NEU",
//       "sexualOrientation": ""
//     });

//     await _firebaseFirestore.doc("groups/${"3dmqnI0k9YTOUYqEOzrR"}").set({
//       "ageRangePreference": [],
//       "chatId": "kxZRlnNjXvkkc8bplRwI",
//       "distancePreference": 0,
//       "genderPreference": [],
//       "interests": [],
//       "matches": [
//         {
//           "chatId": "0wtCaMzkdC1eWwQMzBrI",
//           "matchId": "XXVho87rBhS5peZmj42g",
//         },
//         {
//           "chatId": "CnpYyJYdlCPvl7kJQ8DW",
//           "matchId": "VOo5ZgkacS5oJT1ZoLz9",
//         },
//         {
//           "chatId": "LIjgE2OBsQZihkClzNaL",
//           "matchId": "1i8IZv3oJh34IyVETCJV",
//         },
//       ],
//       "members": [
//         {
//           "age": 0,
//           "id": "QPym0607ClVekJn42rwbAktoJGF3",
//           "name": "Yash",
//           "occupation": "Lynx CTO",
//           "profilePicture":
//               "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
//           "school": "NEU",
//           "gender": "m"
//         },
//       ],
//       "name": "Group 1",
//       "pictures": [],
//       "swipeLeft": [],
//       "swipeRight": [
//         "XXVho87rBhS5peZmj42g",
//         "VOo5ZgkacS5oJT1ZoLz9",
//         "1i8IZv3oJh34IyVETCJV"
//       ]
//     });

//     await _firebaseFirestore.doc("chats/${"kxZRlnNjXvkkc8bplRwI"}").set({
//       "memberGroupIds": [""],
//       "memberIds": ["QPym0607ClVekJn42rwbAktoJGF3"],
//       "messages": [],
//       "lastMessage": null,
//       "timestamp": null,
//     });

//     await _firebaseFirestore.doc("chats/${"0wtCaMzkdC1eWwQMzBrI"}").set({
//       "memberGroupIds": ["XXVho87rBhS5peZmj42g", "3dmqnI0k9YTOUYqEOzrR"],
//       "memberIds": [
//         "L4TCs4mz32d1xqYXC4z3FSE5KUz2",
//         "QPym0607ClVekJn42rwbAktoJGF3"
//       ],
//       "messages": [
//         {
//           "author": {
//             "firstName": "Yash",
//             "id": "QPym0607ClVekJn42rwbAktoJGF3",
//             "imageUrl":
//                 "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
//           },
//           "createdAt": 1692576334009,
//           "id": "9b6b89b9-43ec-4695-ace1-82460c712a55",
//           "text": "hello",
//           "type": "text"
//         },
//         {
//           "author": {
//             "firstName": "name3",
//             "id": "L4TCs4mz32d1xqYXC4z3FSE5KUz2",
//             "imageUrl": ""
//           },
//           "createdAt": 1692665413693,
//           "id": "df470c7e-cc10-4d3f-bdd8-2c7ec3c24224",
//           "text": "Hey yash",
//           "type": "text"
//         }
//       ],
//       "lastMessage": {
//         "author": {
//           "firstName": "name3",
//           "id": "L4TCs4mz32d1xqYXC4z3FSE5KUz2",
//           "imageUrl": ""
//         },
//         "createdAt": 1692665413693,
//         "id": "df470c7e-cc10-4d3f-bdd8-2c7ec3c24224",
//         "text": "Hey yash",
//         "type": "text"
//       },
//       "timestamp": "2021-09-19T22:10:13.693Z",
//     });

//     await _firebaseFirestore.doc("groups/${"XXVho87rBhS5peZmj42g"}").set({
//       "ageRangePreference": [],
//       "chatId": "7Ov8BC37uwaL1Gs6tZBd",
//       "distancePreference": 0,
//       "genderPreference": [],
//       "interests": [],
//       "matches": [
//         {
//           "chatId": "VuF9di5HHaxbJSIcAE8K",
//           "matchId": "VOo5ZgkacS5oJT1ZoLz9",
//         },
//         {
//           "chatId": "CRrccm5WdezKKzbX3jO5",
//           "matchId": "1i8IZv3oJh34IyVETCJV",
//         },
//         {
//           "chatId": "0wtCaMzkdC1eWwQMzBrI",
//           "matchId": "3dmqnI0k9YTOUYqEOzrR",
//         },
//       ],
//       "members": [
//         {
//           "age": 0,
//           "id": "L4TCs4mz32d1xqYXC4z3FSE5KUz2",
//           "name": "name3",
//           "occupation": "",
//           "profilePicture": "",
//           "school": "school",
//           "gender": "m"
//         },
//       ],
//       "name": "Group 2",
//       "pictures": [],
//       "swipeLeft": [],
//       "swipeRight": [
//         "VOo5ZgkacS5oJT1ZoLz9",
//         "1i8IZv3oJh34IyVETCJV",
//         "3dmqnI0k9YTOUYqEOzrR"
//       ]
//     });

//     await _firebaseFirestore.doc("chats/${"CnpYyJYdlCPvl7kJQ8DW"}").set({
//       "memberGroupIds": ["VOo5ZgkacS5oJT1ZoLz9", "3dmqnI0k9YTOUYqEOzrR"],
//       "memberIds": [
//         "SzuElqCUpZWQrMT3p3xlifijgPC2",
//         "QPym0607ClVekJn42rwbAktoJGF3"
//       ],
//       "messages": [
//         {
//           "author": {
//             "firstName": "Yash",
//             "id": "QPym0607ClVekJn42rwbAktoJGF3",
//             "imageUrl":
//                 "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
//           },
//           "createdAt": 1692665623415,
//           "id": "9ad560f0-01f3-48c8-beb8-113718fe6f44",
//           "text": "Hey",
//           "type": "text"
//         }
//       ],
//       "lastMessage": {
//         "author": {
//           "firstName": "Yash",
//           "id": "QPym0607ClVekJn42rwbAktoJGF3",
//           "imageUrl":
//               "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
//         },
//         "createdAt": 1692665623415,
//         "id": "9ad560f0-01f3-48c8-beb8-113718fe6f44",
//         "text": "Hey",
//         "type": "text"
//       },
//       "timestamp": "2021-09-19T22:13:43.415Z",
//     });

//     await _firebaseFirestore.doc("groups/${"VOo5ZgkacS5oJT1ZoLz9"}").set({
//       "ageRangePreference": [],
//       "chatId": "lX95nOlSiZMzAHPAUjU0",
//       "distancePreference": 0,
//       "genderPreference": [],
//       "interests": [],
//       "matches": [
//         {
//           "chatId": "xb8bfA3wbCTSjTLFlREP",
//           "matchId": "1i8IZv3oJh34IyVETCJV",
//         },
//         {
//           "chatId": "VuF9di5HHaxbJSIcAE8K",
//           "matchId": "XXVho87rBhS5peZmj42g",
//         },
//         {
//           "chatId": "CnpYyJYdlCPvl7kJQ8DW",
//           "matchId": "3dmqnI0k9YTOUYqEOzrR",
//         },
//       ],
//       "members": [
//         {
//           "age": 0,
//           "id": "SzuElqCUpZWQrMT3p3xlifijgPC2",
//           "name": "Davide",
//           "occupation": "",
//           "profilePicture": "",
//           "school": "school",
//           "gender": "m"
//         },
//       ],
//       "name": "Group 3",
//       "pictures": [],
//       "swipeLeft": [],
//       "swipeRight": [
//         "XXVho87rBhS5peZmj42g",
//         "1i8IZv3oJh34IyVETCJV",
//         "3dmqnI0k9YTOUYqEOzrR"
//       ]
//     });

//     await _firebaseFirestore.doc("chats/${"LIjgE2OBsQZihkClzNaL"}").set({
//       "memberGroupIds": ["1i8IZv3oJh34IyVETCJV", "3dmqnI0k9YTOUYqEOzrR"],
//       "memberIds": [
//         "6KXNsijtHTMxhbyv1o00yXR3iQT2",
//         "QPym0607ClVekJn42rwbAktoJGF3"
//       ],
//       "messages": [],
//       "lastMessage": null,
//       "timestamp": null,
//     });

//     await _firebaseFirestore.doc("groups/${"1i8IZv3oJh34IyVETCJV"}").set({
//       "ageRangePreference": [],
//       "chatId": "ZIPQtq27wVWkIHgEojX1",
//       "distancePreference": 0,
//       "genderPreference": [],
//       "interests": [],
//       "matches": [
//         {
//           "chatId": "xb8bfA3wbCTSjTLFlREP",
//           "matchId": "VOo5ZgkacS5oJT1ZoLz9",
//         },
//         {
//           "chatId": "CRrccm5WdezKKzbX3jO5",
//           "matchId": "XXVho87rBhS5peZmj42g",
//         },
//         {
//           "chatId": "LIjgE2OBsQZihkClzNaL",
//           "matchId": "3dmqnI0k9YTOUYqEOzrR",
//         },
//       ],
//       "members": [
//         {
//           "age": 0,
//           "id": "6KXNsijtHTMxhbyv1o00yXR3iQT2",
//           "name": "name2",
//           "occupation": "",
//           "profilePicture": "",
//           "school": "school",
//           "gender": "m"
//         },
//       ],
//       "name": "Group 4",
//       "pictures": [],
//       "swipeLeft": [],
//       "swipeRight": [
//         "XXVho87rBhS5peZmj42g",
//         "VOo5ZgkacS5oJT1ZoLz9",
//         "3dmqnI0k9YTOUYqEOzrR"
//       ]
//     });
//     return;
//   }
// }
