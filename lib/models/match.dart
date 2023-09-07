import 'package:equatable/equatable.dart';

import 'models.dart';

class Match extends Equatable {
  final String groupId;
  final Group matchGroup;
  final Chat chat;

  const Match({
    required this.groupId,
    required this.matchGroup,
    required this.chat,
  });

  Match copyWith({
    String? groupId,
    Group? matchGroup,
    Chat? chat,
  }) {
    return Match(
      groupId: groupId ?? this.groupId,
      matchGroup: matchGroup ?? this.matchGroup,
      chat: chat ?? this.chat,
    );
  }

  @override
  List<Object?> get props => [groupId, matchGroup, chat];
}
