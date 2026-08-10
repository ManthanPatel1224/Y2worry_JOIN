import '../../data/models/chat_message_model.dart';

class ChatDetailState {
  const ChatDetailState({
    this.messages = const [],
    this.isLoading = false,
    this.isSending = false,
    this.error,
  });

  final List<ChatMessageModel> messages;

  final bool isLoading;

  final bool isSending;

  final String? error;

  bool get hasMessages => messages.isNotEmpty;

  bool get isEmpty => messages.isEmpty;

  ChatDetailState copyWith({
    List<ChatMessageModel>? messages,
    bool? isLoading,
    bool? isSending,
    String? error,
  }) {
    return ChatDetailState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      isSending: isSending ?? this.isSending,
      error: error,
    );
  }
}
