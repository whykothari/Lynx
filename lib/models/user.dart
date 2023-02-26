import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

/// User Model
class User extends Equatable {
  final String? id;
  final String name;
  final String phoneNumber;
  // final String email;
  // final String password;
  final int age;
  final String sex;
  final String location;
  final String? studiedAt;
  final String? sexualOrientation;
  final String? occupation;
  final String? profilePicture;
  final List<dynamic>? additionalPictures;

  final List<dynamic>? interests;
  final List<String>? sexualPreference;
  final List<int>? ageRangePreference;
  final int? distancePreference;
  // final List<String>? swipeLeft;
  // final List<String>? swipeRight;
  // final List<Map<String, dynamic>>? matches;
  // final int? grade;

  /// Constructor
  const User({
    this.id,
    required this.phoneNumber,
    required this.name,
    required this.age,
    required this.sex,
    required this.location,
    this.studiedAt,
    this.sexualOrientation,
    this.occupation,
    this.profilePicture,
    this.additionalPictures,
    this.interests,
    this.sexualPreference,
    this.ageRangePreference,
    this.distancePreference,
  });

  /// Create empty user
  static const User empty = User(
    id: '',
    phoneNumber: '',
    name: '',
    age: 0,
    sex: '',
    location: '',
    studiedAt: '',
    sexualOrientation: '',
    occupation: '',
    profilePicture: '',
    additionalPictures: [],
    interests: [],
    sexualPreference: [],
    ageRangePreference: [],
    distancePreference: 0,
  );

  /// Get user from Firebase snapshot
  static User fromSnapshot(DocumentSnapshot snap) {
    var data = snap.data() as Map<String, dynamic>?;

    List<String> userSexualPreference = ['Male', 'Female', 'Other'];
    List<int> userAgeRangePreference = [19, 40];
    int userDistancePreference = 30;

    if (data != null) {
      userSexualPreference = (data['sexualPreference'] == null)
          ? userSexualPreference
          : (data['sexualPreference'] as List)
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
      phoneNumber: snap['phoneNumber'],
      name: snap['name'],
      age: snap['age'],
      sex: snap['sex'],
      location: snap['location'],
      studiedAt: snap['studiedAt'],
      sexualOrientation: snap['sexualOrientation'],
      occupation: snap['occupation'],
      profilePicture: snap['profilePicture'],
      additionalPictures: snap['additionalPictures'],
      interests: snap['interests'],
      sexualPreference: userSexualPreference,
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
      'location': location,
      'studiedAt': studiedAt,
      'sexualOrientation': sexualOrientation,
      'occupation': occupation,
      'profilePicture': profilePicture,
      'additionalPictures': additionalPictures,
      'interests': interests,
      'sexualPreference': sexualPreference,
      'ageRangePreference': ageRangePreference,
      'distancePreference': distancePreference,
    };
  }

  /// Function to help updating each user field seperately
  User copyWith({
    String? id,
    String? phoneNumber,
    String? name,
    int? age,
    String? sex,
    String? location,
    String? studiedAt,
    String? sexualOrientation,
    String? occupation,
    String? profilePicture,
    List<dynamic>? additionalPictures,
    List<dynamic>? interests,
    List<String>? sexualPreference,
    List<int>? ageRangePreference,
    int? distancePreference,
  }) {
    return User(
      id: id ?? this.id,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      name: name ?? this.name,
      age: age ?? this.age,
      sex: sex ?? this.sex,
      location: location ?? this.location,
      studiedAt: studiedAt ?? this.studiedAt,
      sexualOrientation: sexualOrientation ?? this.sexualOrientation,
      occupation: occupation ?? this.occupation,
      profilePicture: profilePicture ?? this.profilePicture,
      additionalPictures: additionalPictures ?? this.additionalPictures,
      interests: interests ?? this.interests,
      sexualPreference: sexualPreference ?? this.sexualPreference,
      ageRangePreference: ageRangePreference ?? this.ageRangePreference,
      distancePreference: distancePreference ?? this.distancePreference,
    );
  }

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [
        id,
        phoneNumber,
        name,
        age,
        sex,
        location,
        studiedAt,
        sexualOrientation,
        occupation,
        profilePicture,
        additionalPictures,
        interests,
        sexualPreference,
        ageRangePreference,
        distancePreference,
      ];
}
