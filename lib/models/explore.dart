import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

enum MediaType { video, image }

class Explore extends Equatable {
  final String id;
  final String title;
  final String mediaUrl;
  final String mediaFileName;
  final MediaType mediaType;
  final String name;
  final String promotion;
  final String description;
  final int numFavorites;
  final List<String> favoritedBy;
  // final List<String> bookmarkedBy;
  final Map<String, dynamic> links;

  const Explore({
    required this.id,
    required this.title,
    required this.mediaUrl,
    required this.mediaFileName,
    required this.mediaType,
    required this.name,
    required this.promotion,
    required this.description,
    required this.numFavorites,
    required this.favoritedBy,
    // required this.bookmarkedBy,
    required this.links,
  });

  factory Explore.fromSnapshot(DocumentSnapshot snap) {
    Map<String, dynamic> data = snap.data() as Map<String, dynamic>;
    List<String>? favoritedBy = [];
    // List<String>? bookmarkedBy = [];
    favoritedBy = (data['favoritedBy'] == null)
        ? favoritedBy
        : (data['favoritedBy'] as List)
            .map((favorite) => favorite as String)
            .toList();
    // bookmarkedBy = (data['bookmarkedBy'] == null)
    //     ? bookmarkedBy
    //     : (data['bookmarkedBy'] as List)
    //         .map((bookmark) => bookmark as String)
    //         .toList();
    // print(data);
    return Explore(
      id: snap.id,
      title: data['title'],
      mediaUrl: data['mediaUrl'],
      mediaFileName: data['mediaFileName'],
      mediaType:
          data['mediaType'] == 'video' ? MediaType.video : MediaType.image,
      name: data['name'],
      promotion: data['promotion'],
      description: data['description'],
      numFavorites: data['numFavorites'],
      favoritedBy: favoritedBy,
      // bookmarkedBy: bookmarkedBy,
      links: data['links'] as Map<String, dynamic>,
    );
  }

  // factory Explore.fromMap(Map<String, dynamic> map) {
  //   return Explore(
  //     id: map['id'],
  //     title: map['title'],
  //     mediaUrl: map['mediaUrl'],
  //     mediaFileName: map['mediaFileName'],
  //     mediaType:
  //         map['mediaType'] == 'video' ? MediaType.video : MediaType.image,
  //     name: map['name'],
  //     promotion: map['promotion'],
  //     description: map['description'],
  //     numFavorites: map['numFavorites'],
  //     favoritedBy: map['favoritedBy'] as List<String>,
  //     links: map['links'] as Map<String, dynamic>,
  //   );
  // }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'mediaUrl': mediaUrl,
      'mediaFileName': mediaFileName,
      'mediaType': mediaType == MediaType.video ? 'video' : 'image',
      'name': name,
      'promotion': promotion,
      'description': description,
      'numFavorites': numFavorites,
      'favoritedBy': favoritedBy,
      // 'bookmarkedBy': bookmarkedBy,
      'links': links,
    };
  }

  Explore copyWith({
    String? id,
    String? title,
    String? mediaUrl,
    String? mediaFileName,
    MediaType? mediaType,
    String? name,
    String? promotion,
    String? description,
    int? numFavorites,
    List<String>? favoritedBy,
    // List<String>? bookmarkedBy,
    Map<String, dynamic>? links,
  }) {
    return Explore(
      id: id ?? this.id,
      title: title ?? this.title,
      mediaUrl: mediaUrl ?? this.mediaUrl,
      mediaFileName: mediaFileName ?? this.mediaFileName,
      mediaType: mediaType ?? this.mediaType,
      name: name ?? this.name,
      promotion: promotion ?? this.promotion,
      description: description ?? this.description,
      numFavorites: numFavorites ?? this.numFavorites,
      favoritedBy: favoritedBy ?? this.favoritedBy,
      // bookmarkedBy: bookmarkedBy ?? this.bookmarkedBy,
      links: links ?? this.links,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        mediaUrl,
        mediaFileName,
        mediaType,
        name,
        promotion,
        description,
        numFavorites,
        favoritedBy,
        // bookmarkedBy,
        links
      ];
}
