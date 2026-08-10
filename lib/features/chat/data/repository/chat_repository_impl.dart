import 'dart:io';

import '../datasource/chat_remote_datasource.dart';
import '../models/chat_message_model.dart';
import '../models/chat_model.dart';
import 'chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  ChatRepositoryImpl(this._remoteDataSource);

  final ChatRemoteDataSource _remoteDataSource;

  //==================================================
  // CONVERSATIONS
  //==================================================

  @override
  Future<List<ChatModel>> getConversations() {
    return _remoteDataSource.getConversations();
  }

  //==================================================
  // MESSAGES
  //==================================================

  @override
  Future<List<ChatMessageModel>> getMessages({required int chatId}) {
    return _remoteDataSource.getMessages(chatId: chatId);
  }

  //==================================================
  // SEND TEXT MESSAGE
  //==================================================

  @override
  Future<ChatMessageModel> sendMessage({
    required int chatId,
    required String message,
  }) {
    return _remoteDataSource.sendMessage(chatId: chatId, message: message);
  }

  //==================================================
  // SEND ATTACHMENT
  //==================================================

  @override
  Future<ChatMessageModel> sendAttachment({
    required int chatId,
    required File file,
    required String messageType,
    String message = "",
  }) {
    return _remoteDataSource.sendAttachment(
      chatId: chatId,
      file: file,
      messageType: messageType,
      message: message,
    );
  }

  //==================================================
  // MARK CHAT AS SEEN
  //==================================================

  @override
  Future<void> markChatAsSeen({required int chatId}) {
    return _remoteDataSource.markChatAsSeen(chatId: chatId);
  }

  //==================================================
  // UNREAD COUNT
  //==================================================

  @override
  Future<int> getUnreadCount() {
    return _remoteDataSource.getUnreadCount();
  }
}
