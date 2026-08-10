import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../data/models/chat_model.dart';
import '../../data/repository/chat_repository.dart';
import '../state/chat_state.dart';

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return getIt<ChatRepository>();
});

final chatProvider = AsyncNotifierProvider<ChatNotifier, ChatState>(
  ChatNotifier.new,
);

class ChatNotifier extends AsyncNotifier<ChatState> {
  ChatRepository get _repository => ref.read(chatRepositoryProvider);

  @override
  Future<ChatState> build() async {
    final chats = await _repository.getConversations();

    chats.sort(_sortChats);

    return ChatState(chats: chats, filteredChats: chats);
  }

  //==================================================
  // REFRESH
  //==================================================

  Future<void> refresh() async {
    try {
      final chats = await _repository.getConversations();

      chats.sort(_sortChats);

      final current = state.value;

      state = AsyncData(
        ChatState(
          chats: chats,
          filteredChats: _filterChats(
            chats,
            current?.searchQuery ?? "",
          ),
          searchQuery: current?.searchQuery ?? "",
        ),
      );
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }

  //==================================================
  // SEARCH
  //==================================================

  void search(String query) {
    final current = state.value;

    if (current == null) return;

    state = AsyncData(
      current.copyWith(
        searchQuery: query,
        filteredChats: _filterChats(current.chats, query),
      ),
    );
  }

  //==================================================
  // FILTER
  //==================================================

  List<ChatModel> _filterChats(List<ChatModel> chats, String query) {
    if (query.trim().isEmpty) {
      return chats;
    }

    final value = query.toLowerCase();

    return chats.where((chat) {
      final user = chat.user?.name.toLowerCase() ?? "";

      final professional = chat.professional?.name.toLowerCase() ?? "";

      return user.contains(value) || professional.contains(value);
    }).toList();
  }

  //==================================================
  // SORT
  //==================================================

  int _sortChats(ChatModel a, ChatModel b) {
    final aDate = a.updatedAt ?? DateTime(2000);

    final bDate = b.updatedAt ?? DateTime(2000);

    return bDate.compareTo(aDate);
  }
}
