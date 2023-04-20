// import 'package:equatable/equatable.dart';
// import 'package:intl/intl.dart';

// class Message extends Equatable {
//   final String senderId;
//   final MessageType messageType;
//   final String message;
//   final DateTime datetime;
//   final String timeString;

//   const Message({
//     required this.senderId,
//     required this.messageType,
//     required this.message,
//     required this.datetime,
//     required this.timeString,
//   });

//   factory Message.fromJson(Map<String, dynamic> json, {String? id}) {
//     return Message(
//       senderId: id ?? json['senderId'] as String,
//       messageType: messageMap[json['messageType'] as String] as MessageType,
//       message: json['message'] as String,
//       datetime: json['dateTime'].toDate(),
//       timeString: DateFormat("HH:mm").format(json['dateTime'].toDate()),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'senderId': senderId,
//       'messageType': messageType.toString(),
//       'message': message,
//       'dateTime': datetime,
//       'timeString': timeString,
//     };
//   }

//   @override
//   List<Object> get props => [
//         senderId,
//         messageType,
//         message,
//         datetime,
//         timeString,
//       ];
// }

// enum MessageType { none, text, image, video, gif, link, file }

// final messageMap = {
//   '': MessageType.none,
//   'none': MessageType.none,
//   'text': MessageType.text,
//   'image': MessageType.image,
//   'video': MessageType.video,
//   'gif': MessageType.gif,
//   'link': MessageType.link,
//   'file': MessageType.file,
// };
