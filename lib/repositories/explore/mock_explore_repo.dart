import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

import '/models/models.dart';
import 'explore_repo_factory.dart';

class MockExploreRepo implements ExploreRepository {
  final FakeFirebaseFirestore _firebaseFirestore = FakeFirebaseFirestore();

  // Add a constructor here
  MockExploreRepo() : super() {
    setupMockDatabase();
  }

  @override
  Stream<List<Explore>> getExplores() {
    return _firebaseFirestore.collection('explores').snapshots().map(
        (snaps) => snaps.docs.map((doc) => Explore.fromSnapshot(doc)).toList());
  }

  Future<void> setupMockDatabase() async {
    await _firebaseFirestore.doc("explores/${"fbalb1232eqwjelq34"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/bar-view-with-our-large.jpg?alt=media&token=46287017-b3df-4f2c-88ca-aef5b9e54f5c&_gl=1*7vy2ed*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNDkzLjI5LjAuMA..',
      'mediaType': 'image',
      'name': 'Carroll Place',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Italian American Winebar & Gastropub in Greenwich Village, NYC. Rustic ambiance for cocktails, dinner, brunch, DJ, live music and private events.',
    });
    await _firebaseFirestore.doc("explores/${"sfaesfw43erqw23"}").set({
      'title': 'LYNX TONIGHT',
      'mediaUrl':
          'https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/24687910.jpg?alt=media&token=d6a064f2-b3a2-472c-9a61-ece6e109e555&_gl=1*khlct8*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzUwMjQ2Mi4xMDkuMS4xNjk3NTAyNzc3LjYwLjAuMA..',
      'mediaType': 'image',
      'name': 'The Deep End',
      'promotion': '\$1 oysters, drink specials + fries',
      'description':
          'Chill cocktail bar featuring global bites & weekend brunch amid retro-toy decor & colorful murals.',
    });
    await _firebaseFirestore.doc("explores/${"tehwer424524323"}").set({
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
