import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:lynx/repositories/repositories.dart';

import '/models/models.dart';

class MockExploreRepo implements ExploreRepository {
  final FakeFirebaseFirestore _firebaseFirestore = FakeFirebaseFirestore();
  final StorageRepository storageRepository = StorageRepository();

  // Add a constructor here
  MockExploreRepo() : super() {
    setupMockDatabase();
  }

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
    var snapshot = await _firebaseFirestore
        .collection('explores')
        .where('isAdvertised', isEqualTo: false)
        .get();
    var explores = await Future.wait(snapshot.docs.map((doc) async {
      Explore currExplore = Explore.fromSnapshot(doc);
      final String? mediaUrl = await storageRepository
          .loadExploreImageUrl(currExplore.mediaFileName);
      return currExplore.copyWith(mediaUrl: mediaUrl);
    }));
    return explores;
  }

  @override
  Future<List<Explore>> getAdvertizedExplores() async {
    var snapshot = await _firebaseFirestore
        .collection('explores')
        .where('isAdvertised', isEqualTo: true)
        .get();
    var explores = await Future.wait(snapshot.docs.map((doc) async {
      Explore currExplore = Explore.fromSnapshot(doc);
      final String? mediaUrl = await storageRepository
          .loadExploreImageUrl(currExplore.mediaFileName);
      return currExplore.copyWith(mediaUrl: mediaUrl);
    }));
    return explores;
  }

  @override
  Future<List<Explore>> getFavorites(String userId) async {
    var snapshot = await _firebaseFirestore
        .collection('explores')
        .where('favoritedBy', arrayContains: userId)
        .get();
    var explores = await Future.wait(snapshot.docs.map((doc) async {
      Explore currExplore = Explore.fromSnapshot(doc);
      final String? mediaUrl = await storageRepository
          .loadExploreImageUrl(currExplore.mediaFileName);
      return currExplore.copyWith(mediaUrl: mediaUrl);
    }));
    return explores;
  }

  // @override
  // Future<List<Explore>> getBookmarks(String userId) async {
  //   var snapshot = await _firebaseFirestore
  //       .collection('explores')
  //       .where('bookmarkedBy', arrayContains: userId)
  //       .get();
  //   var explores = await Future.wait(snapshot.docs.map((doc) async {
  //     Explore currExplore = Explore.fromSnapshot(doc);
  //     final String? mediaUrl = await storageRepository
  //         .loadExploreImageUrl(currExplore.mediaFileName);
  //     return currExplore.copyWith(mediaUrl: mediaUrl);
  //   }));
  //   return explores;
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

  Future<void> setupMockDatabase() async {
    await _firebaseFirestore
        .doc("advertised_explores/${"fbalb1232eqwjelq34"}")
        .set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/bar-view-with-our-large.jpg?alt=media&token=46287017-b3df-4f2c-88ca-aef5b9e54f5c&_gl=1*7vy2ed*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNDkzLjI5LjAuMA..',
      'mediaType': 'image',
      'name': 'Carroll Place',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Italian American Winebar & Gastropub in Greenwich Village, NYC. Rustic ambiance for cocktails, dinner, brunch, DJ, live music and private events.',
    });
    await _firebaseFirestore
        .doc("advertised_explores/${"sfaesfw43erqw23"}")
        .set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/24687910.jpg?alt=media&token=d6a064f2-b3a2-472c-9a61-ece6e109e555&_gl=1*khlct8*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNzc3LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'The Deep End',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Chill cocktail bar featuring global bites & weekend brunch amid retro-toy decor & colorful murals.',
    });
    await _firebaseFirestore
        .doc("advertised_explores/${"tehwer424524323"}")
        .set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/Bar%2Bpicture%20(1).JPG?alt=media&token=ceb143ff-41cc-49c6-87a2-95ee946c5968&_gl=1*c9f67*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNjY5LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'Bar Nine',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Intimate, brick-walled hangout with a bar menu, pool table, karaoke, theme parties & trivia nights',
    });
    await _firebaseFirestore.doc("explores/${"1"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/bar-view-with-our-large.jpg?alt=media&token=46287017-b3df-4f2c-88ca-aef5b9e54f5c&_gl=1*7vy2ed*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNDkzLjI5LjAuMA..',
      'mediaType': 'image',
      'name': 'Carroll Place',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Italian American Winebar & Gastropub in Greenwich Village, NYC. Rustic ambiance for cocktails, dinner, brunch, DJ, live music and private events.',
    });
    await _firebaseFirestore.doc("explores/${"2"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/24687910.jpg?alt=media&token=d6a064f2-b3a2-472c-9a61-ece6e109e555&_gl=1*khlct8*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNzc3LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'The Deep End',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Chill cocktail bar featuring global bites & weekend brunch amid retro-toy decor & colorful murals.',
    });
    await _firebaseFirestore.doc("explores/${"3"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/Bar%2Bpicture%20(1).JPG?alt=media&token=ceb143ff-41cc-49c6-87a2-95ee946c5968&_gl=1*c9f67*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNjY5LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'Bar Nine',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Intimate, brick-walled hangout with a bar menu, pool table, karaoke, theme parties & trivia nights',
    });
    await _firebaseFirestore.doc("explores/${"4"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/bar-view-with-our-large.jpg?alt=media&token=46287017-b3df-4f2c-88ca-aef5b9e54f5c&_gl=1*7vy2ed*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNDkzLjI5LjAuMA..',
      'mediaType': 'image',
      'name': 'Carroll Place',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Italian American Winebar & Gastropub in Greenwich Village, NYC. Rustic ambiance for cocktails, dinner, brunch, DJ, live music and private events.',
    });
    await _firebaseFirestore.doc("explores/${"5"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/24687910.jpg?alt=media&token=d6a064f2-b3a2-472c-9a61-ece6e109e555&_gl=1*khlct8*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNzc3LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'The Deep End',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Chill cocktail bar featuring global bites & weekend brunch amid retro-toy decor & colorful murals.',
    });
    await _firebaseFirestore.doc("explores/${"6"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/Bar%2Bpicture%20(1).JPG?alt=media&token=ceb143ff-41cc-49c6-87a2-95ee946c5968&_gl=1*c9f67*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNjY5LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'Bar Nine',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Intimate, brick-walled hangout with a bar menu, pool table, karaoke, theme parties & trivia nights',
    });
    await _firebaseFirestore.doc("explores/${"7"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/bar-view-with-our-large.jpg?alt=media&token=46287017-b3df-4f2c-88ca-aef5b9e54f5c&_gl=1*7vy2ed*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNDkzLjI5LjAuMA..',
      'mediaType': 'image',
      'name': 'Carroll Place',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Italian American Winebar & Gastropub in Greenwich Village, NYC. Rustic ambiance for cocktails, dinner, brunch, DJ, live music and private events.',
    });
    await _firebaseFirestore.doc("explores/${"8"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/24687910.jpg?alt=media&token=d6a064f2-b3a2-472c-9a61-ece6e109e555&_gl=1*khlct8*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNzc3LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'The Deep End',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Chill cocktail bar featuring global bites & weekend brunch amid retro-toy decor & colorful murals.',
    });
    await _firebaseFirestore.doc("explores/${"9"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/Bar%2Bpicture%20(1).JPG?alt=media&token=ceb143ff-41cc-49c6-87a2-95ee946c5968&_gl=1*c9f67*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNjY5LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'Bar Nine',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Intimate, brick-walled hangout with a bar menu, pool table, karaoke, theme parties & trivia nights',
    });
    await _firebaseFirestore.doc("explores/${"10"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/bar-view-with-our-large.jpg?alt=media&token=46287017-b3df-4f2c-88ca-aef5b9e54f5c&_gl=1*7vy2ed*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNDkzLjI5LjAuMA..',
      'mediaType': 'image',
      'name': 'Carroll Place',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Italian American Winebar & Gastropub in Greenwich Village, NYC. Rustic ambiance for cocktails, dinner, brunch, DJ, live music and private events.',
    });
    await _firebaseFirestore.doc("explores/${"20"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/24687910.jpg?alt=media&token=d6a064f2-b3a2-472c-9a61-ece6e109e555&_gl=1*khlct8*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNzc3LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'The Deep End',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Chill cocktail bar featuring global bites & weekend brunch amid retro-toy decor & colorful murals.',
    });
    await _firebaseFirestore.doc("explores/${"30"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/Bar%2Bpicture%20(1).JPG?alt=media&token=ceb143ff-41cc-49c6-87a2-95ee946c5968&_gl=1*c9f67*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNjY5LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'Bar Nine',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Intimate, brick-walled hangout with a bar menu, pool table, karaoke, theme parties & trivia nights',
    });
    await _firebaseFirestore.doc("explores/${"40"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/bar-view-with-our-large.jpg?alt=media&token=46287017-b3df-4f2c-88ca-aef5b9e54f5c&_gl=1*7vy2ed*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNDkzLjI5LjAuMA..',
      'mediaType': 'image',
      'name': 'Carroll Place',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Italian American Winebar & Gastropub in Greenwich Village, NYC. Rustic ambiance for cocktails, dinner, brunch, DJ, live music and private events.',
    });
    await _firebaseFirestore.doc("explores/${"50"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/24687910.jpg?alt=media&token=d6a064f2-b3a2-472c-9a61-ece6e109e555&_gl=1*khlct8*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNzc3LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'The Deep End',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Chill cocktail bar featuring global bites & weekend brunch amid retro-toy decor & colorful murals.',
    });
    await _firebaseFirestore.doc("explores/${"60"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/Bar%2Bpicture%20(1).JPG?alt=media&token=ceb143ff-41cc-49c6-87a2-95ee946c5968&_gl=1*c9f67*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNjY5LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'Bar Nine',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Intimate, brick-walled hangout with a bar menu, pool table, karaoke, theme parties & trivia nights',
    });
    await _firebaseFirestore.doc("explores/${"70"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/bar-view-with-our-large.jpg?alt=media&token=46287017-b3df-4f2c-88ca-aef5b9e54f5c&_gl=1*7vy2ed*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNDkzLjI5LjAuMA..',
      'mediaType': 'image',
      'name': 'Carroll Place',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Italian American Winebar & Gastropub in Greenwich Village, NYC. Rustic ambiance for cocktails, dinner, brunch, DJ, live music and private events.',
    });
    await _firebaseFirestore.doc("explores/${"80"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/24687910.jpg?alt=media&token=d6a064f2-b3a2-472c-9a61-ece6e109e555&_gl=1*khlct8*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNzc3LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'The Deep End',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Chill cocktail bar featuring global bites & weekend brunch amid retro-toy decor & colorful murals.',
    });
    await _firebaseFirestore.doc("explores/${"90"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/Bar%2Bpicture%20(1).JPG?alt=media&token=ceb143ff-41cc-49c6-87a2-95ee946c5968&_gl=1*c9f67*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNjY5LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'Bar Nine',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Intimate, brick-walled hangout with a bar menu, pool table, karaoke, theme parties & trivia nights',
    });
    await _firebaseFirestore.doc("explores/${"100"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/bar-view-with-our-large.jpg?alt=media&token=46287017-b3df-4f2c-88ca-aef5b9e54f5c&_gl=1*7vy2ed*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNDkzLjI5LjAuMA..',
      'mediaType': 'image',
      'name': 'Carroll Place',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Italian American Winebar & Gastropub in Greenwich Village, NYC. Rustic ambiance for cocktails, dinner, brunch, DJ, live music and private events.',
    });
    await _firebaseFirestore.doc("explores/${"200"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/24687910.jpg?alt=media&token=d6a064f2-b3a2-472c-9a61-ece6e109e555&_gl=1*khlct8*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNzc3LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'The Deep End',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Chill cocktail bar featuring global bites & weekend brunch amid retro-toy decor & colorful murals.',
    });
    await _firebaseFirestore.doc("explores/${"300"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/Bar%2Bpicture%20(1).JPG?alt=media&token=ceb143ff-41cc-49c6-87a2-95ee946c5968&_gl=1*c9f67*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNjY5LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'Bar Nine',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Intimate, brick-walled hangout with a bar menu, pool table, karaoke, theme parties & trivia nights',
    });
    await _firebaseFirestore.doc("explores/${"400"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/bar-view-with-our-large.jpg?alt=media&token=46287017-b3df-4f2c-88ca-aef5b9e54f5c&_gl=1*7vy2ed*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNDkzLjI5LjAuMA..',
      'mediaType': 'image',
      'name': 'Carroll Place',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Italian American Winebar & Gastropub in Greenwich Village, NYC. Rustic ambiance for cocktails, dinner, brunch, DJ, live music and private events.',
    });
    await _firebaseFirestore.doc("explores/${"500"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/24687910.jpg?alt=media&token=d6a064f2-b3a2-472c-9a61-ece6e109e555&_gl=1*khlct8*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNzc3LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'The Deep End',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Chill cocktail bar featuring global bites & weekend brunch amid retro-toy decor & colorful murals.',
    });
    await _firebaseFirestore.doc("explores/${"600"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/Bar%2Bpicture%20(1).JPG?alt=media&token=ceb143ff-41cc-49c6-87a2-95ee946c5968&_gl=1*c9f67*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNjY5LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'Bar Nine',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Intimate, brick-walled hangout with a bar menu, pool table, karaoke, theme parties & trivia nights',
    });
    await _firebaseFirestore.doc("explores/${"700"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/bar-view-with-our-large.jpg?alt=media&token=46287017-b3df-4f2c-88ca-aef5b9e54f5c&_gl=1*7vy2ed*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNDkzLjI5LjAuMA..',
      'mediaType': 'image',
      'name': 'Carroll Place',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Italian American Winebar & Gastropub in Greenwich Village, NYC. Rustic ambiance for cocktails, dinner, brunch, DJ, live music and private events.',
    });
    await _firebaseFirestore.doc("explores/${"800"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/24687910.jpg?alt=media&token=d6a064f2-b3a2-472c-9a61-ece6e109e555&_gl=1*khlct8*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNzc3LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'The Deep End',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Chill cocktail bar featuring global bites & weekend brunch amid retro-toy decor & colorful murals.',
    });
    await _firebaseFirestore.doc("explores/${"900"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/Bar%2Bpicture%20(1).JPG?alt=media&token=ceb143ff-41cc-49c6-87a2-95ee946c5968&_gl=1*c9f67*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNjY5LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'Bar Nine',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Intimate, brick-walled hangout with a bar menu, pool table, karaoke, theme parties & trivia nights',
    });
    return;
  }
}
