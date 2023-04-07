// import 'package:rxdart/rxdart.dart';
// import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/repositories/repositories.dart';
import '/models/models.dart';

class DatabaseRepository {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  Stream<User> getUser(String userId) {
    return _firebaseFirestore
        .collection('users')
        .doc(userId)
        .snapshots()
        .map((snap) => User.fromSnapshot(snap));
  }

  Future<void> createUser(User user) async {
    await _firebaseFirestore.collection('users').doc(user.id).set(user.toMap());
  }

  // TODO: check if using ID from auth repo would be faster.
  Future<bool> checkIfUserRegistered(String phoneNumber) async {
    bool isRegistered = false;
    await _firebaseFirestore
        .collection('users')
        .where('phoneNumber', isEqualTo: phoneNumber)
        .get()
        .then((value) {
      if (value.docs.isNotEmpty) {
        isRegistered = true;
      }
    });
    return isRegistered;
  }

  Future<void> updateUser(User user) async {
    return _firebaseFirestore
        .collection('users')
        .doc(user.id)
        .update(user.toMap())
        .then(
          (value) => print('User document updated.'),
        );
  }

  Future<void> updateUserPictures(User user, String imageName) async {
    String downloadUrl =
        await StorageRepository().getDownloadURL(user, imageName);

    return _firebaseFirestore.collection('users').doc(user.id).update({
      'imageUrls': FieldValue.arrayUnion([downloadUrl])
    });
  }

  // Group related logic
  Future<void> createGroup(Group group) async {
    var addedGroup =
        await _firebaseFirestore.collection('group').add(group.toMap());
    for (String userId in group.memberIds!) {
      await _firebaseFirestore.collection('users').doc(userId).update({
        'groupIds': FieldValue.arrayUnion([addedGroup.id])
      });
    }
  }

  Future<void> updateGroup(Group group) async {
    return _firebaseFirestore
        .collection('group')
        .doc(group.id)
        .update(group.toMap())
        .then(
          (value) => print('Group document updated.'),
        );
  }

  Future<void> addMemberToGroup(User user, String groupId) async {
    await _firebaseFirestore.collection('group').doc(groupId).update({
      'memberIds': FieldValue.arrayUnion([user.id])
    });
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayUnion([groupId])
    });
  }

  Future<void> removeMemberFromGroup(User user, String groupId) async {
    await _firebaseFirestore.collection('group').doc(groupId).update({
      'memberIds': FieldValue.arrayRemove([user.id])
    });
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayRemove([groupId])
    });
  }

  Future<void> deleteGroup(User user, String groupId) async {
    await _firebaseFirestore.collection('group').doc(groupId).delete();
    await _firebaseFirestore.collection('users').doc(user.id).update({
      'groupIds': FieldValue.arrayRemove([groupId])
    });
  }

// Swiping logics for groups
// TODO: Do this once groups is done
  Stream<List<Group>> getGroupsToSwipe(Group group) {
    // return Rx.combineLatest2(
    //   getUser(user.id!),
    //   getUsers(user),
    //   (
    //     User currentUser,
    //     List<User> users,
    //   ) {
    //     return users.where(
    //       (user) {
    //         bool isCurrentUser = user.id == currentUser.id;
    //         bool wasSwipedLeft = currentUser.swipeLeft!.contains(user.id);
    //         bool wasSwipedRight = currentUser.swipeRight!.contains(user.id);
    //         bool isMatch = currentUser.matches!.contains(user.id);

    //         bool isWithinAgeRange =
    //             user.age >= currentUser.ageRangePreference![0] &&
    //                 user.age <= currentUser.ageRangePreference![1];

    //         bool isWithinDistance = _getDistance(currentUser, user) <=
    //             currentUser.distancePreference;

    //         if (isCurrentUser) return false;
    //         if (wasSwipedLeft) return false;
    //         if (wasSwipedRight) return false;
    //         if (isMatch) return false;
    //         if (!isWithinAgeRange) return false;
    //         if (!isWithinDistance) return false;
    //         return true;
    //       },
    //     ).toList();
    //   },
    // );
    return Stream.fromIterable([
      [Group.empty]
    ]);
  }

  Future<void> updateGroupSwipe(
    String groupId,
    String matchId,
    bool isSwipeRight,
  ) async {
    if (isSwipeRight) {
      await _firebaseFirestore.collection('groups').doc(groupId).update({
        'swipeRight': FieldValue.arrayUnion([matchId])
      });
    } else {
      await _firebaseFirestore.collection('groups').doc(groupId).update({
        'swipeLeft': FieldValue.arrayUnion([matchId])
      });
    }
  }

  Future<void> updateGroupMatch(
    String groupId,
    String matchId,
  ) async {
    // Create a document in the chat collection to store the messages.
    String chatId = await _firebaseFirestore.collection('chats').add({
      'groupIds': [groupId, matchId],
      'messages': [],
    }).then((value) => value.id);

    // Add the match into the current user document.
    await _firebaseFirestore.collection('groups').doc(groupId).update({
      'matches': FieldValue.arrayUnion([
        {
          'matchId': matchId,
          'chatId': chatId,
        }
      ])
    });
    // Add the match into the other user document.
    await _firebaseFirestore.collection('groups').doc(matchId).update({
      'matches': FieldValue.arrayUnion([
        {
          'matchId': groupId,
          'chatId': chatId,
        }
      ])
    });
  }

  Future<void> deleteMatch(
    String chatId,
    String groupId,
    String matchId,
  ) async {
    // Remove the match from the user document
    await _firebaseFirestore.collection('groups').doc(groupId).update({
      'matches': FieldValue.arrayRemove([
        {'matchId': matchId, 'chatId': chatId}
      ])
    });

    // Remove the match from the user document
    await _firebaseFirestore.collection('groups').doc(matchId).update({
      'matches': FieldValue.arrayRemove([
        {'matchId': groupId, 'chatId': chatId}
      ])
    });

    // Delete the chat document
    await _firebaseFirestore.collection('chats').doc(chatId).delete();
  }

// Matching logic
// TODO: Update when groups done
  Stream<List<Match>> getMatches(Group group) {
    // return Rx.combineLatest3(
    //   getUser(user.id!),
    //   getChats(user.id!),
    //   getUsers(user),
    //   (
    //     User user,
    //     List<Chat> userChats,
    //     List<User> otherUsers,
    //   ) {
    //     return otherUsers.where(
    //       (otherUser) {
    //         List<String> matches = user.matches!
    //             .map((match) => match['matchId'] as String)
    //             .toList();
    //         return matches.contains(otherUser.id);
    //       },
    //     ).map(
    //       (matchUser) {
    //         Chat chat = userChats.where(
    //           (chat) {
    //             return chat.userIds.contains(matchUser.id) &
    //                 chat.userIds.contains(user.id);
    //           },
    //         ).first;

    //         return Match(
    //           userId: user.id!,
    //           matchUser: matchUser,
    //           chat: chat,
    //         );
    //       },
    //     ).toList();
    //   },
    // );
    return Stream.fromIterable([
      [
        Match(
            chat: Chat('', Message() as List),
            matchGroup: Group.empty,
            groupId: '')
      ]
    ]);
  }
}
