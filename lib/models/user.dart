import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;

import 'models.dart';

/// User Model
class User extends Equatable {
  // Required for user account
  final String? id;
  final String phoneNumber;
  // final String? birthday;

  // Required for using app
  final String? groupId;

  // User show details
  final String name;
  final String? profilePicture;
  final int age;
  final String gender;
  final String? school;
  final String? occupation;
  final Location? location;
  final String? hometown;

  // Users' explore
  final List<String>? favorites;
  // final List<String>? bookmarkedExplores;

  // Maybe we'll use later
  // final List<dynamic>? additionalPictures;
  // final String? genderOrientation;
  // final List<dynamic>? interests;
  // final List<String>? genderPreference;
  // final List<int>? ageRangePreference;
  // final int? distancePreference;

  /// Constructor
  const User({
    this.id,
    required this.phoneNumber,
    // this.birthday,
    this.groupId,
    required this.name,
    required this.age,
    required this.gender,
    this.location,
    this.school,
    this.occupation,
    this.profilePicture,
    this.hometown,
    this.favorites,
    // this.bookmarkedExplores,
    // this.genderOrientation,
    // this.additionalPictures,
    // this.interests,
    // this.genderPreference,
    // this.ageRangePreference,
    // this.distancePreference,
  });

  /// Create empty user
  static const User empty = User(
    id: '',
    groupId: '',
    phoneNumber: '',
    name: '',
    age: 0,
    gender: '',
    location: Location.initialLocation,
    school: '',
    occupation: '',
    profilePicture: '',
    // birthday: '',
    hometown: '',
    favorites: [],
    // bookmarkedExplores: [],
    // genderOrientation: '',
    // additionalPictures: [],
    // interests: [],
    // genderPreference: [],
    // ageRangePreference: [],
    // distancePreference: 0,
  );

  /// Get user from Firebase snapshot
  static User fromSnapshot(DocumentSnapshot snap) {
    var data = snap.data() as Map<String, dynamic>?;
    if (data == null) {
      return User.empty;
    }
    // List<String> usergenderPreference = ['Male', 'Female', 'Other'];
    // List<int> userAgeRangePreference = [16, 23];
    // int userDistancePreference = 10;

    // if (data != null) {
    //   usergenderPreference = (data['genderPreference'] == null)
    //       ? usergenderPreference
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
    // }
    List<String> favorites = [];
    favorites = (data['favorites'] == null)
        ? favorites
        : (data['favorites'] as List)
            .map((favorite) => favorite as String)
            .toList();
    // List<String> bookmarkedExplores = [];
    // favorites = (data['bookmarkedExplores'] == null)
    //     ? favorites
    //     : (data['bookmarkedExplores'] as List)
    //         .map((explore) => explore as String)
    //         .toList();

    User user = User(
      id: snap.id,
      groupId: data.toString().contains('groupId') ? snap['groupId'] : '',
      phoneNumber: snap['phoneNumber'],
      name: snap['name'],
      age: snap['age'],
      gender: snap['gender'],
      school: snap['school'],
      occupation: snap['occupation'],
      profilePicture: snap['profilePicture'],
      // birthday: data.toString().contains('birthday') ? snap['birthday'] : '',
      // location: Location.fromJson(snap['location']),
      hometown: snap['hometown'],
      favorites: favorites,
      // bookmarkedExplores: bookmarkedExplores,
      // genderOrientation: snap['genderOrientation'],
      // additionalPictures: snap['additionalPictures'],
      // interests: snap['interests'],
      // genderPreference: usergenderPreference,
      // ageRangePreference: userAgeRangePreference,
      // distancePreference: userDistancePreference,
    );
    return user;
  }

  Map<String, dynamic> toMap() {
    return {
      'phoneNumber': phoneNumber,
      'name': name,
      'age': age,
      'gender': gender,
      'location': location?.name,
      'school': school,
      'occupation': occupation,
      'profilePicture': profilePicture,
      // 'birthday': birthday,
      // 'location': location!.toMap(),
      'hometown': hometown,
      'favorites': favorites,
      // 'bookmarkedExplores': bookmarkedExplores,
      // 'genderOrientation': genderOrientation,
      // 'additionalPictures': additionalPictures,
      // 'interests': interests,
      // 'genderPreference': genderPreference,
      // 'ageRangePreference': ageRangePreference,
      // 'distancePreference': distancePreference,
      'groupId': groupId,
    };
  }

  Map<String, dynamic> userCard() {
    return {
      'id': id,
      'name': name,
      'age': age,
      // 'birthday': birthday,
      'gender': gender,
      'location': location,
      'school': school,
      'occupation': occupation,
      'profilePicture': profilePicture,
      // 'location': location!.toMap(),
      'hometown': hometown,
      // 'genderOrientation': genderOrientation,
      // 'additionalPictures': additionalPictures,
      // 'interests': interests,
      // 'genderPreference': genderPreference,
      // 'ageRangePreference': ageRangePreference,
      // 'distancePreference': distancePreference,
      // 'groupId': groupId,
    };
  }

  chat_ui_types.User toChatUser() {
    return chat_ui_types.User(
      id: id!,
      firstName: name,
      imageUrl: profilePicture,
    );
  }

  /// Function to help updating each user field seperately
  User copyWith({
    String? id,
    String? groupId,
    String? phoneNumber,
    String? name,
    int? age,
    // String? birthday,
    String? gender,
    Location? location,
    String? hometown,
    String? school,
    String? occupation,
    String? profilePicture,
    List<String>? favorites,
    List<String>? bookmarkedExplores,
    // String? genderOrientation,
    // List<dynamic>? additionalPictures,
    // List<dynamic>? interests,
    // List<String>? genderPreference,
    // List<int>? ageRangePreference,
    // int? distancePreference,
  }) {
    return User(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      location: location ?? this.location,
      school: school ?? this.school,
      occupation: occupation ?? this.occupation,
      profilePicture: profilePicture ?? this.profilePicture,
      // birthday: birthday ?? this.birthday,
      hometown: hometown ?? this.hometown,
      favorites: favorites ?? this.favorites,
      // bookmarkedExplores: bookmarkedExplores ?? this.bookmarkedExplores,
      // genderOrientation: genderOrientation ?? this.genderOrientation,
      // additionalPictures: additionalPictures ?? this.additionalPictures,
      // interests: interests ?? this.interests,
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
        groupId,
        phoneNumber,
        name,
        // age,
        // gender,
        // location,
        // school,
        // occupation,
        // profilePicture,
        // birthday,
        // hometown,
        // genderOrientation,
        // additionalPictures,
        // interests,
        // genderPreference,
        // ageRangePreference,
        // distancePreference,
      ];
}
