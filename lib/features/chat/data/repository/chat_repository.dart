import 'dart:io';

import '../models/chat_message_model.dart';
import '../models/chat_model.dart';

abstract class ChatRepository {
  /// ==================================================
  /// CONVERSATIONS
  /// ==================================================

  Future<List<ChatModel>> getConversations();

  /// ==================================================
  /// MESSAGES
  /// ==================================================

  Future<List<ChatMessageModel>> getMessages({required int chatId});

  /// ==================================================
  /// SEND TEXT MESSAGE
  /// ==================================================

  Future<ChatMessageModel> sendMessage({
    required int chatId,
    required String message,
  });

  /// ==================================================
  /// SEND ATTACHMENT
  /// ==================================================

  Future<ChatMessageModel> sendAttachment({
    required int chatId,
    required File file,
    required String messageType,
    String message,
  });

  /// ==================================================
  /// MARK CHAT AS READ
  /// ==================================================

  /// ==================================================
  /// MARK CHAT AS SEEN
  /// ==================================================

  Future<void> markChatAsSeen({
    required int chatId,
  });

  /// ==================================================
  /// UNREAD COUNT
  /// ==================================================

  Future<int> getUnreadCount();
}
