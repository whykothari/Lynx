import 'package:rxdart/rxdart.dart';
// import 'package:rxdart/rxdart.dart';
// import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../group/group_repo_factory.dart';
import '/models/models.dart';
import 'swipe_repo_factory.dart';

class FirebaseSwipeRepo implements SwipeRepository {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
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
            bool hasMoreThanOneMember = group.members.length > 1;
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

            if (!hasMoreThanOneMember) return false;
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
}
