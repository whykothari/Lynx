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
  Future<Explore> getExplore(String exploreId);

  Future<List<Explore>> getExplores();

  Future<List<Explore>> getAdvertizedExplores();

  Future<List<Explore>> getFavorites(String userId);

  // Future<List<Explore>> getBookmarks(String userId);

  Future<void> updateFavorite(String userId, String exploreId, bool isFavorite);

//   Future<void> bookmarkExplore(
//       String userId, String exploreId, bool isbookmark);
}
