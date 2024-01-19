import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lynx/repositories/storage/storage_repository.dart';

import '/models/models.dart';
import 'explore_repo_factory.dart';

class FirebaseExploreRepo implements ExploreRepository {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final StorageRepository storageRepository = StorageRepository();

  @override
  Stream<List<Explore>> getExplores() async* {
    await for (var snapshot
        in _firebaseFirestore.collection('explores').snapshots()) {
      var explores = await Future.wait(snapshot.docs.map((doc) async {
        Map<String, dynamic> currExplore = doc.data();
        currExplore['mediaUrl'] = await storageRepository
            .loadExploreImageUrl(currExplore['mediaFileName']);
        return Explore.fromMap(currExplore);
      }));
      yield explores;
    }
  }

  @override
  Stream<List<Explore>> getAdvertizedExplores() async* {
    await for (var snapshot
        in _firebaseFirestore.collection('advertised_explores').snapshots()) {
      var explores = await Future.wait(snapshot.docs.map((doc) async {
        Map<String, dynamic> currExplore = doc.data();
        currExplore['mediaUrl'] = await storageRepository
            .loadExploreImageUrl(currExplore['mediaFileName']);
        return Explore.fromMap(currExplore);
      }));
      yield explores;
    }
  }
}
