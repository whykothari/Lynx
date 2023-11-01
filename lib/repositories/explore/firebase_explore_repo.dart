import 'package:cloud_firestore/cloud_firestore.dart';

import '/models/models.dart';
import 'explore_repo_factory.dart';

class FirebaseExploreRepo implements ExploreRepository {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  @override
  Stream<List<Explore>> getExplores() {
    return _firebaseFirestore.collection('explores').snapshots().map(
        (snaps) => snaps.docs.map((doc) => Explore.fromSnapshot(doc)).toList());
  }
}
