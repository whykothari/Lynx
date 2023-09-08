import '../../config/globals.dart' as globals;
import '/models/models.dart';
import 'firebase_match_repo.dart';
import 'mock_match_repo.dart';

abstract class MatchRepository {
  factory MatchRepository() {
    if (globals.useMockDb == true) {
      return MockMatchRepo();
    } else {
      return FirebaseMatchRepo();
    }
  }

  Future<void> updateGroupMatch(Group group, Group matchGroup);

  Stream<List<Match>> getMatches(Group group);

  Future<void> deleteMatch(String chatId, String groupId, String matchGroupId);
}
