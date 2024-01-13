import '../../config/globals.dart' as globals;
import '/models/models.dart';
import 'firebase_group_repo.dart';
import 'mock_group_repo.dart';

abstract class GroupRepository {
  factory GroupRepository() {
    if (globals.useMockDb == true) {
      return MockGroupRepo();
    } else {
      return FirebaseGroupRepo(false);
    }
  }

  // Handling all groups
  Stream<String?> getGroupIdStream(String userId);

  Stream<Group> getGroup(String groupId);

  Stream<List<Group>> getGroups(Group group);

  Future<List<String>> createGroup(Group group);

  Future<void> updateGroup(Group group);

  Future<void> addMemberToGroup(User inviter, Group group, User invitedUser);

  Future<void> removeMemberFromGroup(User user, Group group, String chatId);

  Future<void> addPlaceToGroup(Group group, String place);

  Future<void> removePlaceFromGroup(Group group, String place);

  Future<void> deleteGroup(Group group);
}
