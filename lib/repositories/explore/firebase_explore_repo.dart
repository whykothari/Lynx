import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lynx/repositories/storage/storage_repository.dart';

import '/models/models.dart';
import 'explore_repo_factory.dart';

class FirebaseExploreRepo implements ExploreRepository {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final StorageRepository storageRepository = StorageRepository();

  // @override
  // Stream<List<Explore>> getExplores() async* {
  //   await for (var snapshot in _firebaseFirestore
  //       .collection('explores')
  //       .where('isAdvertised', isEqualTo: false)
  //       .snapshots()) {
  //     var explores = await Future.wait(snapshot.docs.map((doc) async {
  //       Explore currExplore = Explore.fromSnapshot(doc);
  //       final String? mediaUrl = await storageRepository
  //           .loadExploreImageUrl(currExplore.mediaFileName);
  //       return currExplore.copyWith(mediaUrl: mediaUrl);
  //     }));
  //     yield explores;
  //   }
  // }

  // @override
  // Stream<List<Explore>> getAdvertizedExplores() async* {
  //   await for (var snapshot in _firebaseFirestore
  //       .collection('explores')
  //       .where('isAdvertised', isEqualTo: true)
  //       .snapshots()) {
  //     var explores = await Future.wait(snapshot.docs.map((doc) async {
  //       Explore currExplore = Explore.fromSnapshot(doc);
  //       final String? mediaUrl = await storageRepository
  //           .loadExploreImageUrl(currExplore.mediaFileName);
  //       return currExplore.copyWith(mediaUrl: mediaUrl);
  //     }));
  //     yield explores;
  //   }
  // }

  // @override
  // Stream<List<Explore>> getFavorites(String userId) async* {
  //   await for (var snapshot in _firebaseFirestore
  //       .collection('explores')
  //       .where('favoritedBy', arrayContains: userId)
  //       .snapshots()) {
  //     var explores = await Future.wait(snapshot.docs.map((doc) async {
  //       Explore currExplore = Explore.fromSnapshot(doc);
  //       final String? mediaUrl = await storageRepository
  //           .loadExploreImageUrl(currExplore.mediaFileName);
  //       return currExplore.copyWith(mediaUrl: mediaUrl);
  //     }));
  //     yield explores;
  //   }
  // }

  // @override
  // Stream<List<Explore>> getBookmarks(String userId) async* {
  //   await for (var snapshot in _firebaseFirestore
  //       .collection('explores')
  //       .where('bookmarkedBy', arrayContains: userId)
  //       .snapshots()) {
  //     var explores = await Future.wait(snapshot.docs.map((doc) async {
  //       Explore currExplore = Explore.fromSnapshot(doc);
  //       final String? mediaUrl = await storageRepository
  //           .loadExploreImageUrl(currExplore.mediaFileName);
  //       return currExplore.copyWith(mediaUrl: mediaUrl);
  //     }));
  //     yield explores;
  //   }
  // }

  @override
  Future<Explore> getExplore(String exploreId) {
    return _firebaseFirestore
        .collection('explores')
        .doc(exploreId)
        .get()
        .then((doc) => Explore.fromSnapshot(doc));
  }

  @override
  Future<List<Explore>> getExplores() async {
    return await _firebaseFirestore
        .collection('explores')
        .where('isAdvertised', isEqualTo: false)
        .get()
        .then((snapshot) =>
            snapshot.docs.map((doc) => Explore.fromSnapshot(doc)).toList());
  }

  @override
  Future<List<Explore>> getAdvertizedExplores() async {
    return await _firebaseFirestore
        .collection('explores')
        .where('isAdvertised', isEqualTo: true)
        .get()
        .then((snapshot) =>
            snapshot.docs.map((doc) => Explore.fromSnapshot(doc)).toList());
  }

  @override
  Future<List<Explore>> getFavorites(String userId) async {
    return await _firebaseFirestore
        .collection('explores')
        .where('favoritedBy', arrayContains: userId)
        .get()
        .then((snapshot) =>
            snapshot.docs.map((doc) => Explore.fromSnapshot(doc)).toList());
  }

  // @override
  // Future<List<Explore>> getBookmarks(String userId) async {
  //   return await _firebaseFirestore
  //       .collection('explores')
  //       .where('bookmarkedBy', arrayContains: userId)
  //       .get()
  //       .then((snapshot) =>
  //           snapshot.docs.map((doc) => Explore.fromSnapshot(doc)).toList());
  // }

  @override
  Future<void> updateFavorite(
      String userId, String exploreId, bool isFavorite) async {
    await _firebaseFirestore.collection('users').doc(userId).update({
      'favorites': isFavorite
          ? FieldValue.arrayUnion([exploreId])
          : FieldValue.arrayRemove([exploreId])
    });
    await _firebaseFirestore.collection('explores').doc(exploreId).update({
      'favoritedBy': isFavorite
          ? FieldValue.arrayUnion([userId])
          : FieldValue.arrayRemove([userId])
    });
    await _firebaseFirestore
        .collection('explores')
        .doc(exploreId)
        .update({'numFavorites': FieldValue.increment(isFavorite ? 1 : -1)});
  }

  // @override
  // Future<void> bookmarkExplore(
  //     String userId, String exploreId, bool isBookmark) async {
  //   await _firebaseFirestore.collection('users').doc(userId).update({
  //     'bookmarkedExplores': isBookmark
  //         ? FieldValue.arrayUnion([exploreId])
  //         : FieldValue.arrayRemove([exploreId])
  //   });
  //   await _firebaseFirestore.collection('explores').doc(exploreId).update({
  //     'bookmarkedBy': isBookmark
  //         ? FieldValue.arrayUnion([userId])
  //         : FieldValue.arrayRemove([userId])
  //   });
  // }
}
