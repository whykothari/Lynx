import 'package:equatable/equatable.dart';

import 'package:flutter_chat_types/flutter_chat_types.dart' as types;

class Chat extends Equatable {
  final String id;
  final List<String> memberGroupIds;
  final List<String> memberIds;
  final List<types.Message> messages;
  final types.Message? lastMessage;
  final String? timestamp;

  const Chat({
    required this.id,
    required this.memberGroupIds,
    required this.memberIds,
    required this.messages,
    required this.lastMessage,
    required this.timestamp,
  });

  /// Create empty user
  static const Chat empty = Chat(
    id: '',
    memberIds: [],
    memberGroupIds: [],
    messages: [],
    lastMessage: null,
    timestamp: null,
  );

  factory Chat.fromJson(Map<String, dynamic> json, {String? id}) {
    List<String> memberIds = (json['memberIds'] as List)
        .map((memberId) => memberId as String)
        .toList();

    List<String> memberGroupIds = (json['memberGroupIds'] as List)
        .map((memberGroupId) => memberGroupId as String)
        .toList();

    List<types.Message> messages = (json['messages'] as List)
        .map((message) => types.Message.fromJson(message))
        .toList();

    messages.sort((a, b) => b.createdAt!.compareTo(a.createdAt!));

    return Chat(
      id: id ?? json['id'],
      memberGroupIds: memberGroupIds,
      memberIds: memberIds,
      messages: messages,
      lastMessage: json['lastMessage'] != null
          ? types.Message.fromJson(json['lastMessage'])
          : null,
      timestamp: json['timestamp'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'memberGroupIds': memberGroupIds,
      'memberIds': memberIds,
      'messages': messages,
      'lastMessage': lastMessage,
      'timestamp': timestamp,
    };
  }

  @override
  List<Object?> get props => [
        id,
        memberGroupIds,
        memberIds,
        messages,
        lastMessage,
        timestamp,
      ];
}
