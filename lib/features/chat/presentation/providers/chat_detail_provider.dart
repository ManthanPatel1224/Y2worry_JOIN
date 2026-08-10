import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/chat_message_model.dart';
import '../../data/repository/chat_repository.dart';
import '../state/chat_detail_state.dart';
import 'chat_provider.dart';

final chatDetailProvider =
    AutoDisposeNotifierProvider<ChatDetailNotifier, ChatDetailState>(
      ChatDetailNotifier.new,
    );

class ChatDetailNotifier extends AutoDisposeNotifier<ChatDetailState> {
  ChatRepository get _repository => ref.read(chatRepositoryProvider);

  Timer? _pollingTimer;

  int? _chatId;

  @override
  ChatDetailState build() {
    ref.onDispose(() {
      stopPolling();
    });

    return const ChatDetailState();
  }

  //==================================================
  // LOAD MESSAGES
  //==================================================

  Future<void> loadMessages({
    required int chatId,
    bool showLoader = true,
  }) async {
    _chatId = chatId;

    if (showLoader) {
      state = state.copyWith(isLoading: true, error: null);
    }

    try {
      final messages = await _repository.getMessages(chatId: chatId);

      messages.sort((a, b) {
        final aDate = a.createdAt ?? DateTime(2000);
        final bDate = b.createdAt ?? DateTime(2000);

        return aDate.compareTo(bDate);
      });

      final hasChanged = _hasMessagesChanged(state.messages, messages);

      if (hasChanged) {
        state = state.copyWith(
          messages: messages,
          isLoading: false,
          error: null,
        );
      } else if (state.isLoading || state.error != null) {
        state = state.copyWith(isLoading: false, error: null);
      }
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  //==================================================
  // REFRESH
  //==================================================

  Future<void> refresh() async {
    if (_chatId == null) return;

    await loadMessages(chatId: _chatId!, showLoader: false);
  }

  //==================================================
  // SEND MESSAGE
  //==================================================

  Future<void> sendMessage({required String message}) async {
    if (_chatId == null) return;

    if (message.trim().isEmpty) return;

    state = state.copyWith(isSending: true);

    try {
      await _repository.sendMessage(chatId: _chatId!, message: message);

      await refresh();

      await ref.read(chatProvider.notifier).refresh();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    } finally {
      state = state.copyWith(isSending: false);
    }
  }

  //==================================================
  // SEND ATTACHMENT
  //==================================================

  Future<void> sendAttachment({
    required File file,
    required String messageType,
    String message = "",
  }) async {
    if (_chatId == null) return;

    state = state.copyWith(isSending: true);

    try {
      await _repository.sendAttachment(
        chatId: _chatId!,
        file: file,
        messageType: messageType,
        message: message,
      );

      await refresh();

      await ref.read(chatProvider.notifier).refresh();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    } finally {
      state = state.copyWith(isSending: false);
    }
  }

  //==================================================
  // MARK CHAT AS SEEN
  //==================================================

  Future<void> markChatAsSeen() async {
    if (_chatId == null) return;

    try {
      await _repository.markChatAsSeen(chatId: _chatId!);

      await ref.read(chatProvider.notifier).refresh();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  //==================================================
  // START POLLING
  //==================================================

  void startPolling() {
    stopPolling();

    _pollingTimer = Timer.periodic(const Duration(seconds: 5), (_) async {
      if (_chatId == null) return;

      await loadMessages(chatId: _chatId!, showLoader: false);
    });
  }

  //==================================================
  // STOP POLLING
  //==================================================

  void stopPolling() {
    _pollingTimer?.cancel();
    _pollingTimer = null;
  }

  //==================================================
  // CLEAR
  //==================================================

  void clear() {
    stopPolling();

    _chatId = null;

    state = const ChatDetailState();
  }

  //==================================================
  // MESSAGE CHANGE DETECTION
  //==================================================

  bool _hasMessagesChanged(
    List<ChatMessageModel> oldMessages,
    List<ChatMessageModel> newMessages,
  ) {
    if (oldMessages.length != newMessages.length) {
      return true;
    }

    if (oldMessages.isEmpty && newMessages.isEmpty) {
      return false;
    }

    if (oldMessages.isEmpty || newMessages.isEmpty) {
      return true;
    }

    final oldLast = oldMessages.last;
    final newLast = newMessages.last;

    return oldLast.id != newLast.id ||
        oldLast.isSeen != newLast.isSeen ||
        oldLast.message != newLast.message ||
        oldLast.attachment != newLast.attachment;
  }
}
