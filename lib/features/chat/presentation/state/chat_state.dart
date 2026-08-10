import '../../data/models/chat_model.dart';

class ChatState {
  const ChatState({
    required this.chats,
    required this.filteredChats,
    this.searchQuery = '',
  });

  final List<ChatModel> chats;

  final List<ChatModel> filteredChats;

  final String searchQuery;

  bool get isEmpty => filteredChats.isEmpty;

  bool get isNotEmpty => filteredChats.isNotEmpty;

  int get totalChats => chats.length;

  /// Active conversations only
  int get activeChats =>
      chats.where((chat) => chat.isActive).length;

  /// Read-only conversations
  int get readOnlyChats =>
      chats.where((chat) => !chat.isActive).length;

  ChatState copyWith({
    List<ChatModel>? chats,
    List<ChatModel>? filteredChats,
    String? searchQuery,
  }) {
    return ChatState(
      chats: chats ?? this.chats,
      filteredChats: filteredChats ?? this.filteredChats,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}