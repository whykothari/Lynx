import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lynx/repositories/user/user_repo_factory.dart';

import '/models/models.dart';

class StorageRepository {
  final FirebaseStorage storage = FirebaseStorage.instance;

  // Upload images for user profile and chats
  Future<void> uploadImage(User user, XFile image) async {
    try {
      await storage
          .ref('${user.id}/${image.name}')
          .putFile(
            File(image.path),
          )
          .then(
            (value) => UserRepository().updateUserPictures(
              user,
              image.name,
            ),
          );
    } catch (err) {
      print(err);
    }
  }

  // // Update this to Upload images for chats
  // Future<void> uploadChatImage(User user, XFile image) async {
  // }

  // Update this to upload videos for chats
  // Future<void> uploadChatVideo(User user, XFile video) async {
  // }

  // Update this to upload gif for chats
  // Future<void> uploadChatGifs(User user, XFile gif) async {
  // }

  // Update this to upload files for chats
  // Future<void> uploadChatFiles(User user, XFile file) async {
  // }

  Future<String> getDownloadURL(User user, String imageName) async {
    String downloadURL =
        await storage.ref('${user.id}/$imageName').getDownloadURL();
    return downloadURL;
  }
}
