import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:lynx/repositories/chat/chat_repo_factory.dart';
import 'package:lynx/repositories/group/group_repo_factory.dart';
import 'package:rxdart/rxdart.dart';

import '/models/models.dart';
import 'match_repo_factory.dart';
// import '/repositories/repositories.dart';

class MockMatchRepo implements MatchRepository {
  final FakeFirebaseFirestore _firebaseFirestore = FakeFirebaseFirestore();
  final GroupRepository _groupRepository = GroupRepository();
  final ChatRepository _chatRepository = ChatRepository();

  @override
  Future<void> updateGroupMatch(
    Group group,
    Group matchGroup,
  ) async {
    // Create a document in the chat collection to store the messages.
    String chatId = await _firebaseFirestore.collection('chats').add({
      'memberGroupIds': [group.id, matchGroup.id],
      // Union of member ids from group and matchGroup
      'memberIds': group.members!.map((e) => e["id"]).toList() +
          matchGroup.members!.map((e) => e["id"]).toList(),
      'messages': [],
    }).then((value) => value.id);

    // Add the match into the current group document.
    await _firebaseFirestore.collection('groups').doc(group.id).update({
      'matches': FieldValue.arrayUnion([
        {
          'matchId': matchGroup.id,
          'chatId': chatId,
        }
      ])
    });
    // Add the match into the other group document.
    await _firebaseFirestore.collection('groups').doc(matchGroup.id).update({
      'matches': FieldValue.arrayUnion([
        {
          'matchId': group.id,
          'chatId': chatId,
        }
      ])
    });
  }

  @override
  Stream<List<Match>> getMatches(Group group) {
    return Rx.combineLatest3(
      _groupRepository.getGroup(group.id!),
      _chatRepository.getChats(group.id!),
      _groupRepository.getGroups(group),
      (
        Group group,
        List<Chat> groupChats,
        List<Group> otherGroups,
      ) {
        return otherGroups.where(
          (otherGroup) {
            List<String> matches = group.matches!
                .map((match) => match['matchId'] as String)
                .toList();
            return matches.contains(otherGroup.id);
          },
        ).map(
          (matchGroup) {
            Chat chat = groupChats.where(
              (chat) {
                return chat.memberGroupIds.contains(matchGroup.id) &
                    chat.memberGroupIds.contains(group.id);
              },
            ).first;

            return Match(
              groupId: group.id!,
              matchGroup: matchGroup,
              chat: chat,
            );
          },
        ).toList();
      },
    );
  }

  @override
  Future<void> deleteMatch(
      String chatId, String groupId, String matchGroupId) async {
    // Remove the match from the user document
    await _firebaseFirestore.collection('groups').doc(groupId).update({
      'matches': FieldValue.arrayRemove([
        {'matchId': matchGroupId, 'chatId': chatId}
      ])
    });
    // Remove the match from the user document
    await _firebaseFirestore.collection('groups').doc(matchGroupId).update({
      'matches': FieldValue.arrayRemove([
        {'matchId': groupId, 'chatId': chatId}
      ])
    });
    // Delete the chat document
    await _firebaseFirestore.collection('chats').doc(chatId).delete();
  }
}
