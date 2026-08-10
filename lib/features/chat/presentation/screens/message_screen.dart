import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/connectivity/network_guard.dart';
import '../../../../core/state/error_state.dart';
import '../../../../core/utils/app_size.dart';
import '../providers/chat_provider.dart';
import '../widgets/chat_app_bar.dart';
import '../widgets/chat_detail/chat_detail_screen.dart';
import '../widgets/chat_empty_state.dart';
import '../widgets/chat_loading.dart';
import '../widgets/chat_tile.dart';

class MessageScreen extends ConsumerWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    AppSize.init(context);

    final state = ref.watch(chatProvider);

    return Scaffold(
      body: Column(
        children: [
          ChatAppBar(
            totalChats: state.maybeWhen(
              data: (chatState) => chatState.activeChats,
              orElse: () => 0,
            ),
            onSearch: (value) {
              ref.read(chatProvider.notifier).search(value);
            },
          ),
          Expanded(
            child: NetworkGuard(
              child: state.when(
                loading: () => const ChatLoading(),

                error: (error, stackTrace) {
                  return ErrorState(
                    title: "Something went wrong",
                    message: error.toString(),
                    onRetry: () async {
                      await ref.read(chatProvider.notifier).refresh();
                    },
                  );
                },

                data: (chatState) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      await ref.read(chatProvider.notifier).refresh();
                    },
                    child: CustomScrollView(
                      physics: const BouncingScrollPhysics(
                        parent: AlwaysScrollableScrollPhysics(),
                      ),
                      slivers: [
                        if (chatState.isEmpty)
                          const SliverFillRemaining(
                            hasScrollBody: false,
                            child: ChatEmptyState(),
                          )
                        else
                          SliverPadding(
                            padding: EdgeInsets.fromLTRB(
                              AppSize.w(18),
                              AppSize.h(20), // was 8
                              AppSize.w(18),
                              AppSize.h(20),
                            ),
                            sliver: SliverList.builder(
                              itemCount: chatState.filteredChats.length,
                              itemBuilder: (context, index) {
                                final chat = chatState.filteredChats[index];

                                return ChatTile(
                                  chat: chat,
                                  onTap: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            ChatDetailScreen(chat: chat),
                                      ),
                                    );

                                    if (context.mounted) {
                                      await ref
                                          .read(chatProvider.notifier)
                                          .refresh();
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
