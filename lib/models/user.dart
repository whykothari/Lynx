import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;

import 'models.dart';

/// User Model
class User extends Equatable {
  final String? id;
  final String? groupId;
  final String name;
  final String phoneNumber;
  final int age;
  final String sex;
  final String? birthday;
  final Location? location;
  final String? hometown;
  final String? school;
  final String? occupation;
  final String? sexualOrientation;
  final String? profilePicture;
  final List<dynamic>? additionalPictures;

  final List<dynamic>? interests;
  final List<String>? genderPreference;
  final List<int>? ageRangePreference;
  final int? distancePreference;
  // final String email;
  // final String password;
  // final List<String>? swipeLeft;
  // final List<String>? swipeRight;
  // final List<Map<String, dynamic>>? matches;
  // final int? grade;

  /// Constructor
  const User({
    this.id,
    this.groupId,
    required this.phoneNumber,
    required this.name,
    required this.age,
    required this.sex,
    this.birthday,
    this.location,
    this.hometown,
    this.school,
    this.sexualOrientation,
    this.occupation,
    this.profilePicture,
    this.additionalPictures,
    this.interests,
    this.genderPreference,
    this.ageRangePreference,
    this.distancePreference,
  });

  /// Create empty user
  static const User empty = User(
    id: '',
    groupId: '',
    phoneNumber: '',
    name: '',
    age: 0,
    sex: '',
    birthday: '',
    location: Location.initialLocation,
    hometown: '',
    school: '',
    sexualOrientation: '',
    occupation: '',
    profilePicture: '',
    additionalPictures: [],
    interests: [],
    genderPreference: [],
    ageRangePreference: [],
    distancePreference: 0,
  );

  /// Get user from Firebase snapshot
  static User fromSnapshot(DocumentSnapshot snap) {
    var data = snap.data() as Map<String, dynamic>?;

    List<String> usergenderPreference = ['Male', 'Female', 'Other'];
    List<int> userAgeRangePreference = [16, 23];
    int userDistancePreference = 10;

    if (data != null) {
      usergenderPreference = (data['genderPreference'] == null)
          ? usergenderPreference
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

    User user = User(
      id: snap.id,
      groupId: data.toString().contains('groupId') ? snap['groupId'] : '',
      phoneNumber: snap['phoneNumber'],
      name: snap['name'],
      age: snap['age'],
      sex: snap['sex'],
      birthday: data.toString().contains('birthday') ? snap['birthday'] : '',
      // location: Location.fromJson(snap['location']),
      hometown: snap['hometown'],
      school: snap['school'],
      sexualOrientation: snap['sexualOrientation'],
      occupation: snap['occupation'],
      profilePicture: snap['profilePicture'],
      additionalPictures: snap['additionalPictures'],
      interests: snap['interests'],
      genderPreference: usergenderPreference,
      ageRangePreference: userAgeRangePreference,
      distancePreference: userDistancePreference,
    );
    return user;
  }

  Map<String, dynamic> toMap() {
    return {
      'phoneNumber': phoneNumber,
      'name': name,
      'age': age,
      'sex': sex,
      'birthday': birthday,
      // 'location': location!.toMap(),
      'location': location!.name,
      'hometown': hometown,
      'school': school,
      'sexualOrientation': sexualOrientation,
      'occupation': occupation,
      'profilePicture': profilePicture,
      'additionalPictures': additionalPictures,
      'interests': interests,
      'genderPreference': genderPreference,
      'ageRangePreference': ageRangePreference,
      'distancePreference': distancePreference,
      'groupId': groupId,
    };
  }

  Map<String, dynamic> userCard() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'sex': sex,
      // 'location': location!.toMap(),
      'location': location,
      // 'hometown': hometown,
      'school': school,
      // 'sexualOrientation': sexualOrientation,
      // 'occupation': occupation,
      'profilePicture': profilePicture,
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
    String? birthday,
    String? sex,
    Location? location,
    String? hometown,
    String? school,
    String? sexualOrientation,
    String? occupation,
    String? profilePicture,
    List<dynamic>? additionalPictures,
    List<dynamic>? interests,
    List<String>? genderPreference,
    List<int>? ageRangePreference,
    int? distancePreference,
  }) {
    return User(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      name: name ?? this.name,
      birthday: birthday ?? this.birthday,
      age: age ?? this.age,
      sex: sex ?? this.sex,
      location: location ?? this.location,
      hometown: hometown ?? this.hometown,
      school: school ?? this.school,
      sexualOrientation: sexualOrientation ?? this.sexualOrientation,
      occupation: occupation ?? this.occupation,
      profilePicture: profilePicture ?? this.profilePicture,
      additionalPictures: additionalPictures ?? this.additionalPictures,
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
        groupId,
        phoneNumber,
        name,
        age,
        sex,
        birthday,
        location,
        hometown,
        school,
        sexualOrientation,
        occupation,
        profilePicture,
        additionalPictures,
        interests,
        genderPreference,
        ageRangePreference,
        distancePreference,
      ];
}
