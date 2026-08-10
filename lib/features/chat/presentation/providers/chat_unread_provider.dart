import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../data/repository/chat_repository.dart';

final chatUnreadRepositoryProvider = Provider<ChatRepository>((ref) {
  return getIt<ChatRepository>();
});

final chatUnreadProvider = AsyncNotifierProvider<ChatUnreadNotifier, int>(
  ChatUnreadNotifier.new,
);

class ChatUnreadNotifier extends AsyncNotifier<int> {
  ChatRepository get _repository => ref.read(chatUnreadRepositoryProvider);

  @override
  Future<int> build() async {
    return await _repository.getUnreadCount();
  }

  Future<void> refresh() async {
    try {
      final count = await _repository.getUnreadCount();

      state = AsyncData(count);
    } catch (_) {}
  }

  void updateCount(int count) {
    state = AsyncData(count);
  }

  void clear() {
    state = const AsyncData(0);
  }
}
