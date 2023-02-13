import 'package:flutter/foundation.dart';

class User {
  String name = '';
  String userId = '';
  String email = '';
  String password = '';
  int age = 0;
  String location = '';
  String? phoneNumber;

  String? sex;
  String? sexualOrientation;
  String? occupation;
  var interests = [];
  var profilePicture = '';
  var additionalPictures = [];

  String? studiedAt;
  int? grade;
}
