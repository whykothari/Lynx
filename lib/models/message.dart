class Message {
  final String senderId;
  final MessageType messageType;
  late final DateTime messageTime = DateTime.now();
  final String message;

  final String groupId;

  Message({
      this.senderId = '',
      this.messageType = MessageType.none,
      this.message = '',
      this.groupId = ''
  });
}

enum MessageType { none, text, image, video, gif, link, file }
