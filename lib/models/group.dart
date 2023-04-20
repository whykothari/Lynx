import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

import 'models.dart';

/// User Model
class Group extends Equatable {
  final String? id;
  final String name;
  final String chatId;
  final List<dynamic>? memberIds;
  final Location? location;
  final List<dynamic>? pictures;

  final List<dynamic>? interests;
  final List<String>? genderPreference;
  final List<int>? ageRangePreference;
  final int? distancePreference;
  // final List<String>? swipeLeft;
  // final List<String>? swipeRight;
  // final List<Map<String, dynamic>>? matches;
  // final int? grade;

  /// Constructor
  const Group({
    this.id,
    required this.name,
    required this.chatId,
    required this.memberIds,
    this.location,
    this.pictures,
    this.interests,
    this.genderPreference,
    this.ageRangePreference,
    this.distancePreference,
  });

  /// Create empty user
  static const Group empty = Group(
    id: '',
    name: '',
    chatId: '',
    memberIds: [],
    location: Location.initialLocation,
    pictures: [],
    interests: [],
    genderPreference: [],
    ageRangePreference: [],
    distancePreference: 0,
  );

  /// Get user from Firebase snapshot
  static Group fromSnapshot(DocumentSnapshot snap) {
    var data = snap.data() as Map<String, dynamic>?;

    List<String> groupGenderPreference = ['Male', 'Female', 'Other'];
    List<int> userAgeRangePreference = [16, 23];
    int userDistancePreference = 10;

    if (data != null) {
      groupGenderPreference = (data['genderPreference'] == null)
          ? groupGenderPreference
          : (data['genderPreference'] as List)
              .map((sex) => sex as String)
              .toList();
      userAgeRangePreference = (data['ageRangePreference'] == null)
          ? userAgeRangePreference
          : (data['ageRangePreference'] as List)
              .map((age) => age as int)
              .toList();
      userDistancePreference = (data['distancePreference'] == null)
          ? userDistancePreference
          : data['distancePreference'];
    }

    Group group = Group(
      id: snap.id,
      name: snap['name'],
      chatId: snap['chatId'],
      memberIds: snap['memberIds'],
      //location: data.toString().contains('location') ? snap['location'] : '',
      //pictures: data.toString().contains('pictures') ? snap['pictures'] : '',
      interests: data.toString().contains('interests') ? snap['interests'] : '',
      genderPreference: groupGenderPreference,
      ageRangePreference: userAgeRangePreference,
      distancePreference: userDistancePreference,
    );
    return group;
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'chatId': chatId,
      'memberIds': memberIds,
      'location': location!.toMap(),
      'pictures': pictures,
      'interests': interests,
      'genderPreference': genderPreference,
      'ageRangePreference': ageRangePreference,
      'distancePreference': distancePreference,
    };
  }

  /// Function to help updating each user field seperately
  Group copyWith({
    String? id,
    String? name,
    String? chatId,
    List<dynamic>? memberIds,
    Location? location,
    List<dynamic>? pictures,
    List<dynamic>? interests,
    List<String>? genderPreference,
    List<int>? ageRangePreference,
    int? distancePreference,
  }) {
    return Group(
      id: id ?? this.id,
      name: name ?? this.name,
      chatId: chatId ?? this.chatId,
      memberIds: memberIds ?? this.memberIds,
      location: location ?? this.location,
      pictures: pictures ?? this.pictures,
      interests: interests ?? this.interests,
      genderPreference: genderPreference ?? this.genderPreference,
      ageRangePreference: ageRangePreference ?? this.ageRangePreference,
      distancePreference: distancePreference ?? this.distancePreference,
    );
  }

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [
        id,
        name,
        chatId,
        memberIds,
        location,
        pictures,
        interests,
        genderPreference,
        ageRangePreference,
        distancePreference,
      ];
}
