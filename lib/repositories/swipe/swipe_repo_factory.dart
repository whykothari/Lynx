import '../../config/globals.dart' as globals;
import '/models/models.dart';
import 'firebase_swipe_repo.dart';
import 'mock_swipe_repo.dart';

abstract class SwipeRepository {
  factory SwipeRepository() {
    if (globals.useMockDb == true) {
      return MockSwipeRepo();
    } else {
      return FirebaseSwipeRepo();
    }
  }

// Swiping logics for groups
  Stream<List<Group>> getGroupsToSwipe(Group group);

  Future<void> updateGroupSwipe(
      String groupId, String matchId, bool isSwipeRight);
}
