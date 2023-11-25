import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

import 'models.dart';

/// User Model
class Group extends Equatable {
  // Required for group
  final String? id;
  final String name;
  final String chatId;
  final List<Map<String, dynamic>>? members;
  final bool isFull;

  // Required to show
  final String? location;
  // final Location? location;
  final List<dynamic>? places;

  // Required for swiping and matching
  final List<String>? swipeLeft;
  final List<String>? swipeRight;
  final List<Map<String, dynamic>>? matches;

  // final List<dynamic>? pictures;
  // final List<String>? genderPreference;
  // final List<int>? ageRangePreference;
  // final int? distancePreference;
  // final int? grade;

  /// Constructor
  const Group({
    this.id,
    required this.name,
    required this.chatId,
    required this.members,
    this.location,
    this.places,
    this.swipeLeft,
    this.swipeRight,
    this.matches,
    this.isFull = false,
    // this.pictures,
    // this.genderPreference,
    // this.ageRangePreference,
    // this.distancePreference,
  });

  /// Create empty user
  static const Group empty = Group(
    id: '',
    name: '',
    chatId: '',
    members: [],
    location: '',
    // location: Location.initialLocation,
    places: [],
    swipeLeft: [],
    swipeRight: [],
    matches: [],
    isFull: false,
    // pictures: [],
    // genderPreference: [],
    // ageRangePreference: [],
    // distancePreference: 0,
  );

  /// Get user from Firebase snapshot
  static Group fromSnapshot(DocumentSnapshot snap) {
    if (!snap.exists) {
      return Group.empty;
    }
    var data = snap.data() as Map<String, dynamic>;
    String dataAsStr = data.toString();

    // List<String> groupGenderPreference = ['Male', 'Female', 'Other'];
    // List<int> userAgeRangePreference = [16, 23];
    // int userDistancePreference = 10;

    if (data.isNotEmpty) {
      //   groupGenderPreference = (data['genderPreference'] == null)
      //       ? groupGenderPreference
      //       : (data['genderPreference'] as List)
      //           .map((gender) => gender as String)
      //           .toList();
      //   userAgeRangePreference = (data['ageRangePreference'] == null)
      //       ? userAgeRangePreference
      //       : (data['ageRangePreference'] as List)
      //           .map((age) => age as int)
      //           .toList();
      //   userDistancePreference = (data['distancePreference'] == null)
      //       ? userDistancePreference
      //       : data['distancePreference'];

      Group group = Group(
        id: snap.id,
        name: snap['name'],
        chatId: snap['chatId'],
        members: (snap['members'] as List)
            .map((member) => member as Map<String, dynamic>)
            .toList(),
        // location: data.toString().contains('location') ? data['location'] : '',
        places: dataAsStr.contains('places') ? data['places'] : [],
        swipeLeft: (snap['swipeLeft'] as List)
            .map((swipeLeft) => swipeLeft as String)
            .toList(),
        swipeRight: (snap['swipeRight'] as List)
            .map((swipeRight) => swipeRight as String)
            .toList(),
        matches: (snap['matches'] as List)
            .map((match) => match as Map<String, dynamic>)
            .toList(),
        isFull: snap['isFull'],
        //pictures: data.toString().contains('pictures') ? snap['pictures'] : '',
        // genderPreference: groupGenderPreference,
        // ageRangePreference: userAgeRangePreference,
        // distancePreference: userDistancePreference,
      );
      return group;
    } else {
      return Group.empty;
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'chatId': chatId,
      'members': members,
      'location': location,
      // 'location': location!.toMap(),
      'places': places,
      'swipeLeft': swipeLeft,
      'swipeRight': swipeRight,
      'matches': matches,
      'isFull': isFull,
      // 'pictures': pictures,
      // 'genderPreference': genderPreference,
      // 'ageRangePreference': ageRangePreference,
      // 'distancePreference': distancePreference,
    };
  }

  /// Function to help updating each user field seperately
  Group copyWith({
    String? id,
    String? name,
    String? chatId,
    List<Map<String, dynamic>>? members,
    String? location,
    // Location? location,
    List<dynamic>? places,
    List<String>? swipeLeft,
    List<String>? swipeRight,
    List<Map<String, dynamic>>? matches,
    bool? isFull,
    // List<dynamic>? pictures,
    // List<String>? genderPreference,
    // List<int>? ageRangePreference,
    // int? distancePreference,
  }) {
    return Group(
      id: id ?? this.id,
      name: name ?? this.name,
      chatId: chatId ?? this.chatId,
      members: members ?? this.members,
      location: location ?? this.location,
      places: places ?? this.places,
      swipeLeft: swipeLeft ?? this.swipeLeft,
      swipeRight: swipeRight ?? this.swipeRight,
      matches: matches ?? this.matches,
      isFull: isFull ?? this.isFull,
      // pictures: pictures ?? this.pictures,
      // genderPreference: genderPreference ?? this.genderPreference,
      // ageRangePreference: ageRangePreference ?? this.ageRangePreference,
      // distancePreference: distancePreference ?? this.distancePreference,
    );
  }

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [
        id,
        name,
        chatId,
        members,
        location,
        places,
        swipeLeft,
        swipeRight,
        matches,
        isFull,
        // pictures,
        // genderPreference,
        // ageRangePreference,
        // distancePreference,
      ];
}
