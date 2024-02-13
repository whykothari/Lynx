import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';
import 'package:lynx/log.dart';

import '/models/models.dart';

class StorageRepository {
  final FirebaseStorage storage = FirebaseStorage.instance;
  final Reference ref = FirebaseStorage.instance.ref();

  // Upload images for user profile and chats
  Future<String?> uploadImage(User user, XFile image) async {
    try {
      File img = File(image.path);
      // Get temporary directory
      final dir = await getTemporaryDirectory();
      final targetPath = "${dir.absolute.path}/temp.jpg";

      // Resize and compress the image
      XFile? compressedImage = await FlutterImageCompress.compressAndGetFile(
        img.absolute.path,
        targetPath,
        quality: 70, // Adjust the quality as needed
        minWidth: 900,
        minHeight: 900,
      );

      if (compressedImage != null) {
        // Upload to Firebase Storage
        try {
          var task = storage
              .ref('${user.id}/${image.name}')
              .putFile(File(compressedImage.path));
          var snapshot = await task.whenComplete(() {});
          String downloadUrl = await snapshot.ref.getDownloadURL();
          logger.i('Image uploaded: $downloadUrl');
          return downloadUrl; // Return the URL of the uploaded image
        } catch (err) {
          logger.i('Error uploading image: ${image.name}');
          loggerWS.e(err);
          return null;
        }
      } else {
        logger.e('Error compressing image: ${image.name}');
        return null;
      }
    } catch (err, stackTrace) {
      logger.i('Error converting image: ${image.name}');
      loggerWS.e(err);
      loggerWS.e(stackTrace);
      return null;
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

  Future<String?> loadExploreImageUrl(String imageName) async {
    try {
      String downloadURL =
          await ref.child('explores').child(imageName).getDownloadURL();
      return downloadURL;
    } catch (err) {
      logger.i('Error loading explore image url: $imageName');
      loggerWS.e(err);
    }
    return null;
  }
}
