import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:lynx/repositories/group/group_repo_factory.dart';
import 'package:rxdart/rxdart.dart';

import '/models/models.dart';
import 'swipe_repo_factory.dart';

class MockSwipeRepo implements SwipeRepository {
  final FakeFirebaseFirestore _firebaseFirestore = FakeFirebaseFirestore();
  final GroupRepository _groupRepository = GroupRepository();

// Swiping logics for groups
  @override
  Stream<List<Group>> getGroupsToSwipe(Group group) {
    return Rx.combineLatest2(
      _groupRepository.getGroup(group.id!),
      _groupRepository.getGroups(group),
      (
        Group currentGroup,
        List<Group> groups,
      ) {
        Set<String> placesCurrent = Set.from(currentGroup.places!);
        List<Group> listGroups = groups.where(
          (group) {
            bool isCurrentGroup = group.id == currentGroup.id;
            bool wasSwipedLeft = currentGroup.swipeLeft!.contains(group.id);
            bool wasSwipedRight = currentGroup.swipeRight!.contains(group.id);
            bool isMatch =
                currentGroup.matches!.any((map) => map.containsKey(group.id));

            // bool isWithinAgeRange =
            //     user.age >= currentGroup.ageRangePreference![0] &&
            //         user.age <= currentGroup.ageRangePreference![1];

            // bool isWithinDistance = _getDistance(currentGroup, user) <=
            //     currentGroup.distancePreference;

            if (isCurrentGroup) return false;
            if (wasSwipedLeft) return false;
            if (wasSwipedRight) return false;
            if (isMatch) return false;
            // if (!isWithinAgeRange) return false;
            // if (!isWithinDistance) return false;
            return true;
          },
        ).toList();
        listGroups.sort((a, b) {
          Set<String> placesa = Set.from(a.places!);
          Set<String> placesb = Set.from(b.places!);
          return placesCurrent
              .intersection(placesa)
              .length
              .compareTo(placesCurrent.intersection(placesb).length);
        });
        return listGroups;
      },
    );
  }

  @override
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

  Future<void> setupMockDatabase() async {
    await _firebaseFirestore
        .doc("users/${"QPym0607ClVekJn42rwbAktoJGF3"}")
        .set({
      "additionalPictures": [],
      "age": 25,
      // "ageRangePreference": [],
      // "birthday": "25",
      // "distancePreference": 0,
      "gender": "m",
      // "genderPreference": [],
      "groupId": "3dmqnI0k9YTOUYqEOzrR",
      "hometown": "",
      "location": "Boston",
      "places": [],
      // "interests": [],
      "name": "Yash",
      "occupation": "Lynx CTO",
      "phoneNumber": "+15555550100",
      "profilePicture":
          "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
      "school": "NEU",
      "sexualOrientation": ""
    });

    await _firebaseFirestore.doc("groups/${"3dmqnI0k9YTOUYqEOzrR"}").set({
      // "ageRangePreference": [],
      "chatId": "kxZRlnNjXvkkc8bplRwI",
      // "distancePreference": 0,
      // "genderPreference": [],
      // "interests": [],
      "places": [],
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
          "age": 25,
          "id": "QPym0607ClVekJn42rwbAktoJGF3",
          "name": "Yash",
          "occupation": "Lynx CTO",
          "profilePicture":
              "https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80",
          "school": "NEU",
          "gender": "m"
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
      // "ageRangePreference": [],
      "chatId": "7Ov8BC37uwaL1Gs6tZBd",
      // "distancePreference": 0,
      // "genderPreference": [],
      // "interests": [],
      "places": [],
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
          "gender": "m"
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
          "gender": "m"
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
          "gender": "m"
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
