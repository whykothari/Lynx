import 'package:equatable/equatable.dart';

import 'models.dart';

class Match extends Equatable {
  final String groupId;
  final Group matchGroup;
  final String chatId;

  const Match({
    required this.groupId,
    required this.matchGroup,
    required this.chatId,
  });

  Match copyWith({
    String? groupId,
    Group? matchGroup,
    String? chatId,
  }) {
    return Match(
      groupId: groupId ?? this.groupId,
      matchGroup: matchGroup ?? this.matchGroup,
      chatId: chatId ?? this.chatId,
    );
  }

  @override
  List<Object?> get props => [groupId, matchGroup, chatId];
}
