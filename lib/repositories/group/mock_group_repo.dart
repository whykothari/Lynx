import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:lynx/log.dart';
import 'package:lynx/models/models.dart' as lynx_models;

import 'group_repo_factory.dart';

class MockGroupRepo implements GroupRepository {
  final FakeFirebaseFirestore _firebaseFirestore = FakeFirebaseFirestore();

  // Constructor
  MockGroupRepo() : super() {
    setupMockDatabase();
  }

  // Handling all groups
  @override
  Stream<String?> getGroupIdStream(String userId) {
    return _firebaseFirestore
        .collection('users')
        .doc(userId)
        .snapshots()
        .map((userDoc) {
      return userDoc.data()?['groupId'] as String?;
    });
  }

  @override
  Stream<lynx_models.Group> getGroup(String groupId) {
    Stream<lynx_models.Group> group = _firebaseFirestore
        .collection('groups')
        .doc(groupId)
        .snapshots()
        .map((snap) => lynx_models.Group.fromSnapshot(snap));
    return group;
  }

  @override
  Stream<List<lynx_models.Group>> getGroups(lynx_models.Group group) {
    return _firebaseFirestore.collection('groups').snapshots().map((snaps) =>
        snaps.docs.map((doc) => lynx_models.Group.fromSnapshot(doc)).toList());
  }

  @override
  Future<List<String>> createGroup(lynx_models.Group group) async {
    // Create a document in the chat collection to store the messages.
    String chatId = await _firebaseFirestore.collection('chats').add({
      'memberGroupIds': ([group.id]).toList(),
      'memberIds': group.members.map((e) => e["id"]).toList(),
      'messages': [],
    }).then((value) => value.id);
    group = group.copyWith(chatId: chatId);
    // print(group);
    var addedGroup =
        await _firebaseFirestore.collection('groups').add(group.toMap());
    // print(addedGroup);
    for (Map<String, dynamic> user in group.members) {
      await _firebaseFirestore.collection('users').doc(user["id"]).update({
        'groupId': addedGroup.id
        //'groupIds': FieldValue.arrayUnion([addedGroup.id])
      });
    }
    return [addedGroup.id, chatId];
  }

  @override
  Future<void> updateGroup(lynx_models.Group group) async {
    return _firebaseFirestore
        .collection('groups')
        .doc(group.id)
        .update(group.toMap())
        .then(
          (value) => logger.i('Group document updated.'),
        );
  }

  @override
  Future<void> addMemberToGroup(lynx_models.User inviter,
      lynx_models.Group group, lynx_models.User invitedUser) async {
    lynx_models.NotificationPayload groupInviteNotificationPayload =
        lynx_models.GroupInviteNotificationPayload(
            groupId: group.id!,
            groupName: group.name,
            inviterId: inviter.id!,
            inviterName: inviter.name);
    await _firebaseFirestore
        .collection('notifications')
        .where('user_id', isEqualTo: invitedUser.id)
        .where('isSeen', isEqualTo: false)
        .where('payload', isEqualTo: groupInviteNotificationPayload.toJson())
        .get()
        .then((value) async {
      if (value.docs.isNotEmpty) {
        return lynx_models.Notification.fromSnapshot(value.docs.first);
      } else {
        String notificationId =
            await _firebaseFirestore.collection('notifications').add({
          'user_id': invitedUser.id,
          'type': lynx_models.NotificationType.groupInvite.index,
          'payload': groupInviteNotificationPayload.toJson(),
          'isSeen': false,
          'createdAt': DateTime.now().toIso8601String(),
        }).then((value) => value.id);
        logger.i("New notification created with ID: $notificationId");
      }
    });
  }

  @override
  Future<void> removeMemberFromGroup(
      lynx_models.User user, lynx_models.Group group, String chatId) async {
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
  Future<void> addPlaceToGroup(lynx_models.Group group, String place) async {
    getGroup(group.id!).listen((group) async {
      if (group.places!.length == 5) {
        logger.i("Cant add more than 5 places");
      } else {
        await _firebaseFirestore.collection('groups').doc(group.id).update({
          'places': FieldValue.arrayUnion([place])
        });
      }
    });
  }

  @override
  Future<void> removePlaceFromGroup(
      lynx_models.Group group, String place) async {
    getGroup(group.id!).listen((group) async {
      if (group.places!.isEmpty) {
        logger.i("No places to remove");
      } else {
        await _firebaseFirestore.collection('groups').doc(group.id).update({
          'places': FieldValue.arrayRemove([place])
        });
      }
    });
  }

  @override
  Future<void> deleteGroup(lynx_models.Group group) async {
    for (Map<String, dynamic> user in group.members) {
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
    await _firebaseFirestore.doc("groups/${"group1"}").set({
      "name": "group1",
      "chatId": "chat1",
      "members": [
        {
          "age": 0,
          "id": "user1",
          "name": "Name1",
          "occupation": "Job1",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
        {
          "age": 0,
          "id": "user2",
          "name": "Name2",
          "occupation": "Job2",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
      ],
      "places": ["Bar Nine", "Cafe 1369", "Cafe Nero", "Cafe 472", "Cafe 472"],
      'isFull': false,
      "matches": [
        {"chatId": "chat12", "matchId": "group2"},
        {"chatId": "chat13", "matchId": "group3"},
      ],
      "pictures": [],
      "swipeLeft": ["group5"],
      "swipeRight": ["group2", "group3", "group4"],
    });

    await _firebaseFirestore.doc("groups/${"group2"}").set({
      "ageRangePreference": [],
      "chatId": "chat2",
      "distancePreference": 0,
      "genderPreference": [],
      "interests": [],
      "places": ["Bar Nine", "Cafe 1369", "Cafe Nero", "Cafe 472", "Cafe 472"],
      "matches": [
        {"chatId": "chat12", "matchId": "group1"},
      ],
      "members": [
        {
          "age": 0,
          "id": "user3",
          "name": "Name3",
          "occupation": "Job3",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
        {
          "age": 0,
          "id": "user4",
          "name": "Name4",
          "occupation": "Job4",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
        {
          "age": 0,
          "id": "user5",
          "name": "Name5",
          "occupation": "Job5",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
      ],
      "name": "group2",
      "pictures": [],
      "swipeLeft": [],
      "swipeRight": ["group1"],
      'isFull': false,
    });

    await _firebaseFirestore.doc("groups/${"group3"}").set({
      "ageRangePreference": [],
      "chatId": "chat3",
      "distancePreference": 0,
      "genderPreference": [],
      "interests": [],
      "places": ["Bar Nine", "Cafe 1369", "Cafe Nero", "Cafe 472", "Cafe 472"],
      "matches": [
        {"chatId": "chat13", "matchId": "group1"},
      ],
      "members": [
        {
          "age": 0,
          "id": "user6",
          "name": "Name6",
          "occupation": "Job6",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
        {
          "age": 0,
          "id": "user7",
          "name": "Name7",
          "occupation": "Job7",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
      ],
      "name": "group3",
      "pictures": [],
      "swipeLeft": [],
      "swipeRight": ["group1"],
      'isFull': false,
    });

    await _firebaseFirestore.doc("groups/${"group4"}").set({
      "ageRangePreference": [],
      "chatId": "chat4",
      "distancePreference": 0,
      "genderPreference": [],
      "interests": [],
      "places": ["Bar Nine", "Cafe 1369", "Cafe Nero", "Cafe 472", "Cafe 472"],
      "matches": [],
      "members": [
        {
          "age": 0,
          "id": "user8",
          "name": "Name8",
          "occupation": "Job8",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
        {
          "age": 0,
          "id": "user9",
          "name": "Name9",
          "occupation": "Job5",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
      ],
      "name": "group4",
      "pictures": [],
      "swipeLeft": ["group1"],
      "swipeRight": [],
      'isFull': false,
    });

    await _firebaseFirestore.doc("groups/${"group5"}").set({
      "ageRangePreference": [],
      "chatId": "chat5",
      "distancePreference": 0,
      "genderPreference": [],
      "interests": [],
      "places": ["Bar Nine", "Cafe 1369", "Cafe Nero", "Cafe 472", "Cafe 472"],
      "matches": [],
      "members": [
        {
          "age": 0,
          "id": "user10",
          "name": "Name10",
          "occupation": "Job5",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
        {
          "age": 0,
          "id": "user11",
          "name": "Name11",
          "occupation": "Job5",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
      ],
      "name": "group5",
      "pictures": [],
      "swipeLeft": ["group1"],
      "swipeRight": [],
      'isFull': false,
    });

    await _firebaseFirestore.doc("groups/${"group6"}").set({
      "ageRangePreference": [],
      "chatId": "chat6",
      "distancePreference": 0,
      "genderPreference": [],
      "interests": [],
      "places": ["Bar Nine", "Cafe 1369", "Cafe Nero", "Cafe 472", "Cafe 472"],
      "matches": [],
      "members": [
        {
          "age": 0,
          "id": "user12",
          "name": "Name12",
          "occupation": "Job5",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
        {
          "age": 0,
          "id": "user13",
          "name": "Name13",
          "occupation": "Job5",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
      ],
      "name": "group6",
      "pictures": [],
      "swipeLeft": [],
      "swipeRight": [],
      'isFull': false,
    });

    await _firebaseFirestore.doc("groups/${"group7"}").set({
      "ageRangePreference": [],
      "chatId": "chat7",
      "distancePreference": 0,
      "genderPreference": [],
      "interests": [],
      "places": ["Bar Nine", "Cafe 1369", "Cafe Nero", "Cafe 472", "Cafe 472"],
      "matches": [],
      "members": [
        {
          "age": 0,
          "id": "user14",
          "name": "Name14",
          "occupation": "Job5",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
        {
          "age": 0,
          "id": "user15",
          "name": "Name15",
          "occupation": "Job5",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
      ],
      "name": "group7",
      "pictures": [],
      "swipeLeft": [],
      "swipeRight": [],
      'isFull': false,
    });

    await _firebaseFirestore.doc("groups/${"group8"}").set({
      "ageRangePreference": [],
      "chatId": "chat8",
      "distancePreference": 0,
      "genderPreference": [],
      "interests": [],
      "places": ["Bar Nine", "Cafe 1369", "Cafe Nero", "Cafe 472", "Cafe 472"],
      "matches": [],
      "members": [
        {
          "age": 0,
          "id": "user16",
          "name": "Name16",
          "occupation": "Job5",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
        {
          "age": 0,
          "id": "user17",
          "name": "Name17",
          "occupation": "Job5",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
        {
          "age": 0,
          "id": "user18",
          "name": "Name18",
          "occupation": "Job5",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
        {
          "age": 0,
          "id": "user19",
          "name": "Name19",
          "occupation": "Job5",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
        },
      ],
      "name": "group8",
      "pictures": [],
      "swipeLeft": [],
      "swipeRight": [],
      'isFull': false,
    });
    return;
  }
}
