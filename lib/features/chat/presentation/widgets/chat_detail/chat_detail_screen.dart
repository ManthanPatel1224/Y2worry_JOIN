import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/di/injection.dart';
import '../../../../../core/services/attachment_picker_service.dart';
import '../../../../../core/services/local_storage_service.dart';
import '../../../../../core/state/error_state.dart';
import '../../../data/models/chat_model.dart';
import '../../providers/chat_detail_provider.dart';
import '../../providers/chat_provider.dart';
import 'chat_detail_app_bar.dart';
import 'chat_input_bar.dart';
import 'chat_message_list.dart';

class ChatDetailScreen extends ConsumerStatefulWidget {
  const ChatDetailScreen({super.key, required this.chat});

  final ChatModel chat;

  @override
  ConsumerState<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends ConsumerState<ChatDetailScreen> {
  final TextEditingController _controller = TextEditingController();

  final ScrollController _scrollController = ScrollController();

  final LocalStorageService _storage = getIt<LocalStorageService>();

  final AttachmentPickerService _picker = getIt<AttachmentPickerService>();

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      final notifier = ref.read(chatDetailProvider.notifier);

      await notifier.loadMessages(chatId: widget.chat.id);

      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToLatest(animated: false);
      });

      await notifier.markChatAsSeen();

      notifier.startPolling();

      await ref.read(chatProvider.notifier).refresh();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();

    ref.read(chatDetailProvider.notifier).clear();

    super.dispose();
  }

  void _scrollToLatest({bool animated = true}) {
    if (!_scrollController.hasClients) return;

    if (animated) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    } else {
      _scrollController.jumpTo(0);
    }
  }

  Future<void> _sendMessage() async {
    final text = _controller.text.trim();

    if (text.isEmpty) return;

    _controller.clear();

    await ref.read(chatDetailProvider.notifier).sendMessage(message: text);

    _scrollToLatest();
  }

  Future<void> _pickGallery() async {
    try {
      final File? file = await _picker.pickGalleryImage();

      if (file == null) return;

      await ref
          .read(chatDetailProvider.notifier)
          .sendAttachment(file: file, messageType: "image");

      _scrollToLatest();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> _pickCamera() async {
    final File? file = await _picker.pickCameraImage();

    if (file == null) return;

    await ref
        .read(chatDetailProvider.notifier)
        .sendAttachment(file: file, messageType: "image");
  }

  Future<void> _pickDocument() async {
    final File? file = await _picker.pickDocument();

    if (file == null) return;

    await ref
        .read(chatDetailProvider.notifier)
        .sendAttachment(file: file, messageType: "file");
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(chatDetailProvider);

    ref.listen(chatDetailProvider, (previous, next) {
      final previousCount = previous?.messages.length ?? 0;

      if (next.messages.length > previousCount) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollToLatest();
        });
      }
    });

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      resizeToAvoidBottomInset: true,
      body: Column(
        children: [
          /// Header (Always Visible)
          ChatDetailAppBar(chat: widget.chat),

          /// Content
          Expanded(
            child: Builder(
              builder: (context) {
                if (state.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.error != null) {
                  return ErrorState(
                    title: "Something went wrong",
                    message: state.error!,
                    onRetry: () {
                      ref
                          .read(chatDetailProvider.notifier)
                          .loadMessages(chatId: widget.chat.id);
                    },
                  );
                }

                if (state.messages.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        "Start your conversation",
                        textAlign: TextAlign.center,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.copyWith(color: Colors.grey),
                      ),
                    ),
                  );
                }

                return ChatMessageList(
                  controller: _scrollController,
                  messages: state.messages,
                  currentUserId: _storage.currentUser?.id ?? 0,
                );
              },
            ),
          ),

          /// Input (Always Visible)
          ChatInputBar(
            controller: _controller,
            isSending: state.isSending,
            onSend: _sendMessage,
            onGalleryTap: _pickGallery,
            onCameraTap: _pickCamera,
            onFileTap: _pickDocument,
            enabled: widget.chat.isActive,
          ),
        ],
      ),
    );
  }
}
