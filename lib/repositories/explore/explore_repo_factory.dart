import '../../config/globals.dart' as globals;
import '/models/models.dart';
import 'firebase_explore_repo.dart';
import 'mock_explore_repo.dart';

abstract class ExploreRepository {
  factory ExploreRepository() {
    if (globals.useMockDb == true) {
      return MockExploreRepo();
    } else {
      return FirebaseExploreRepo();
    }
  }

  // Get all explores
  Stream<List<Explore>> getExplores();
  Stream<List<Explore>> getAdvertizedExplores();
}
