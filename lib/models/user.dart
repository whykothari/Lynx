import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;

import 'models.dart';

/// User Model
class User extends Equatable {
  // Required for user account
  final String? id;
  final String phoneNumber;
  final String? birthday;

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
    this.birthday,
    this.groupId,
    required this.name,
    required this.age,
    required this.gender,
    this.location,
    this.school,
    this.occupation,
    this.profilePicture,
    this.hometown,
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
    birthday: '',
    hometown: '',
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
      birthday: data.toString().contains('birthday') ? snap['birthday'] : '',
      // location: Location.fromJson(snap['location']),
      hometown: snap['hometown'],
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
      'location': location!.name,
      'school': school,
      'occupation': occupation,
      'profilePicture': profilePicture,
      'birthday': birthday,
      // 'location': location!.toMap(),
      'hometown': hometown,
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
    String? birthday,
    String? gender,
    Location? location,
    String? hometown,
    String? school,
    String? occupation,
    String? profilePicture,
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
      birthday: birthday ?? this.birthday,
      hometown: hometown ?? this.hometown,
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
        age,
        gender,
        location,
        school,
        occupation,
        profilePicture,
        birthday,
        hometown,
        // genderOrientation,
        // additionalPictures,
        // interests,
        // genderPreference,
        // ageRangePreference,
        // distancePreference,
      ];

  static List<User> users = [
    const User(
      id: '1',
      name: 'John',
      phoneNumber: '1111111111',
      age: 25,
      profilePicture:
          'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      occupation: 'Job Title Here', gender: 'Male',
    ),
    const User(
      id: '2',
      name: 'Tamara',
      phoneNumber: '2222222222',
      age: 30,
      profilePicture:
          'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // ],
      occupation: 'Job Title Here', gender: 'Female',
    ),
    const User(
      id: '3',
      name: 'User3',
      phoneNumber: '3333333333',
      age: 25,
      profilePicture:
          'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      occupation: 'Job Title Here', gender: 'Male',
    ),
    const User(
      id: '4',
      name: 'User4',
      phoneNumber: '4444444444',
      age: 30,
      profilePicture:
          'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // ],
      occupation: 'Job Title Here', gender: 'Female',
    ),
    const User(
      id: '5',
      name: 'User5',
      phoneNumber: '5555555555',
      age: 25,
      profilePicture:
          'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      occupation: 'Job Title Here', gender: 'Male',
    ),
    const User(
      id: '6',
      name: 'User6',
      phoneNumber: '6666666666',
      age: 30,
      profilePicture:
          'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // ],
      occupation: 'Job Title Here', gender: 'Female',
    ),
    const User(
      id: '7',
      name: 'User7',
      phoneNumber: '7777777777',
      age: 25,
      profilePicture:
          'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      occupation: 'Job Title Here', gender: 'Male',
    ),
    const User(
      id: '8',
      name: 'User8',
      phoneNumber: '8888888888',
      age: 30,
      profilePicture:
          'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // ],
      occupation: 'Job Title Here', gender: 'Female',
    ),
    const User(
      id: '9',
      name: 'User9',
      phoneNumber: '9999999999',
      age: 25,
      profilePicture:
          'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      // 'https://images.unsplash.com/photo-1595623238469-fc58b3839cf6?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=755&q=80',
      occupation: 'Job Title Here', gender: 'Male',
    ),
    const User(
      id: '10',
      name: 'User10',
      phoneNumber: '1231231231',
      age: 30,
      profilePicture:
          'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // 'https://images.unsplash.com/photo-1622023459113-9b195477d9c4?ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&ixlib=rb-1.2.1&auto=format&fit=crop&w=671&q=80',
      // ],
      occupation: 'Job Title Here', gender: 'Female',
    ),
  ];
}
