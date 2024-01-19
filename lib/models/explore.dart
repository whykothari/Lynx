import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

enum MediaType { video, image }

class Explore extends Equatable {
  final String title;
  final String mediaUrl;
  final String mediaFileName;
  final MediaType mediaType;
  final String name;
  final String promotion;
  final String description;
  final Map<String, dynamic> links;

  const Explore({
    required this.title,
    required this.mediaUrl,
    required this.mediaFileName,
    required this.mediaType,
    required this.name,
    required this.promotion,
    required this.description,
    required this.links,
  });

  factory Explore.fromSnapshot(DocumentSnapshot snap) {
    Map<String, dynamic> data = snap.data() as Map<String, dynamic>;

    return Explore(
      title: data['title'],
      mediaUrl: data['mediaUrl'],
      mediaFileName: data['mediaFileName'],
      mediaType:
          data['mediaType'] == 'video' ? MediaType.video : MediaType.image,
      name: data['name'],
      promotion: data['promotion'],
      description: data['description'],
      links: data['links'] as Map<String, dynamic>,
    );
  }

  factory Explore.fromMap(Map<String, dynamic> map) {
    return Explore(
      title: map['title'],
      mediaUrl: map['mediaUrl'],
      mediaFileName: map['mediaFileName'],
      mediaType:
          map['mediaType'] == 'video' ? MediaType.video : MediaType.image,
      name: map['name'],
      promotion: map['promotion'],
      description: map['description'],
      links: map['links'] as Map<String, dynamic>,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'mediaUrl': mediaUrl,
      'mediaFileName': mediaFileName,
      'mediaType': mediaType == MediaType.video ? 'video' : 'image',
      'name': name,
      'promotion': promotion,
      'description': description,
      'links': links,
    };
  }

  @override
  List<Object?> get props => [
        title,
        mediaUrl,
        mediaFileName,
        mediaType,
        name,
        promotion,
        description,
        links,
      ];
}
