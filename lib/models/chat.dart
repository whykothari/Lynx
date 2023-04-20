import 'package:equatable/equatable.dart';

import 'package:flutter_chat_types/flutter_chat_types.dart' as types;

class Chat extends Equatable {
  final String id;
  final List<String> memberIds;
  final List<types.Message> messages;

  const Chat({
    required this.id,
    required this.memberIds,
    required this.messages,
  });

  /// Create empty user
  static const Chat empty = Chat(
    id: '',
    memberIds: [],
    messages: [],
  );

  factory Chat.fromJson(Map<String, dynamic> json, {String? id}) {
    List<String> memberIds = (json['memberIds'] as List)
        .map((memberId) => memberId as String)
        .toList();

    List<types.Message> messages = (json['messages'] as List)
        .map((message) => types.Message.fromJson(message))
        .toList();

    messages.sort((a, b) => b.createdAt!.compareTo(a.createdAt!));

    return Chat(
      id: id ?? json['id'],
      memberIds: memberIds,
      messages: messages,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'memberIds': memberIds,
      'messages': messages,
    };
  }

  @override
  List<Object> get props => [id, memberIds, messages];
}
