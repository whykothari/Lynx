import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as chat_ui_types;
import 'package:uuid/uuid.dart';

import '/models/models.dart';
import '/repositories/repositories.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final DatabaseRepository _databaseRepository;
  // final StorageRepository _storageRepository;
  StreamSubscription? _chatSubscription;

  ChatBloc({
    required DatabaseRepository databaseRepository,
    // required StorageRepository storageRepository,
  })  : _databaseRepository = databaseRepository,
        // _storageRepository = storageRepository,
        super(ChatLoading()) {
    on<LoadChat>(_onLoadChat);
    on<UpdateChat>(_onUpdateChat);
    on<AddMessage>(_onAddMessage);
    on<DeleteChat>(_onDeleteChat);
  }

  void _onLoadChat(
    LoadChat event,
    Emitter<ChatState> emit,
  ) {
    _chatSubscription =
        _databaseRepository.getChat(event.chatId!).listen((chat) {
      add(UpdateChat(chat: chat));
    });
  }

  void _onAddMessage(
    AddMessage event,
    Emitter<ChatState> emit,
  ) {
    if (state is ChatLoaded) {
      final state = this.state as ChatLoaded;

      final chat_ui_types.Message message = chat_ui_types.TextMessage(
        author: event.user,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        id: const Uuid().v4(),
        text: event.message,
      );
      // TODO: Add functionality to send images, videos, gifs, etc.
      // final Message message = Message(
      //   senderId: event.userId,
      //   messageType: event.messageType,
      //   message: event.message,
      //   datetime: DateTime.now(),
      //   timeString: DateFormat("HH:mm").format(DateTime.now()),
      // );

      _databaseRepository.addMessage(state.chat.id, message);
      emit(ChatLoaded(chat: state.chat));
    }
  }

  void _onUpdateChat(
    UpdateChat event,
    Emitter<ChatState> emit,
  ) {
    emit(ChatLoaded(chat: event.chat));
  }

  void _onDeleteChat(
    DeleteChat event,
    Emitter<ChatState> emit,
  ) {
    _chatSubscription?.cancel();

    if (state is ChatLoaded) {
      // _databaseRepository.deleteMatch(
      //   state.chat.id,
      //   event.userId,
      //   event.matchUserId,
      // );

      emit(const ChatDeleted());
    }
  }

  @override
  Future<void> close() {
    _chatSubscription?.cancel();
    return super.close();
  }
}
