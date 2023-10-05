// import '../../config/globals.dart' as globals;
// import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;
// import 'firebase_database_repo.dart';
// import 'mock_database_repo.dart';
// import '/models/models.dart';

// abstract class DatabaseRepository {
//   factory DatabaseRepository() {
//     if (globals.useMockDb == true) {
//       return MockDatabaseRepo();
//     } else {
//       return FirebaseDatabaseRepo();
//     }
//   }

//   Stream<User> getUser(String userId);

//   Future<void> createUser(User user);

//   Future<bool> checkIfUserRegistered(String uid);

//   Future<String?> getUserIdByPhoneNumber(String phoneNumber);

//   Future<User?> getUserByPhoneNumber(String phoneNumber);

//   Future<void> updateUser(User user);

//   Future<void> updateUserPictures(User user, String imageName);

//   // Handling all chats
//   Stream<Chat> getChat(String chatId);

//   Stream<List<Chat>> getChats(String groupId);

//   Future<void> addMessage(String chatId, chat_ui_types.Message message);

//   // Handling all groups
//   Stream<Group> getGroup(String groupId);

//   Stream<List<Group>> getGroups(Group group);

//   Future<List<String>> createGroup(Group group);

//   Future<void> updateGroup(Group group);

//   Future<void> addMemberToGroup(User user, Group group, String chatId);

//   Future<void> removeMemberFromGroup(User user, Group group, String chatId);

//   Future<void> deleteGroup(Group group);

// // Swiping logics for groups
//   Stream<List<Group>> getGroupsToSwipe(Group group);

//   Future<void> updateGroupSwipe(
//       String groupId, String matchId, bool isSwipeRight);

//   Future<void> updateGroupMatch(Group group, Group matchGroup);

//   Stream<List<Match>> getMatches(Group group);

//   Future<void> deleteMatch(String chatId, String groupId, String matchGroupId);
// }
