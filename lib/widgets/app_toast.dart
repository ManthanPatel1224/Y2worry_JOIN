import 'dart:ui';
import 'package:flutter/material.dart';

class AppToast {
  static OverlayEntry? _currentToast;

  static void show(
      BuildContext context, {
        required String message,
        bool isError = false,
        bool isTop = true,
      }) {
    /// 🔥 REMOVE PREVIOUS TOAST (avoid stacking)
    _currentToast?.remove();

    final overlay = Overlay.of(context);

    final overlayEntry = OverlayEntry(
      builder: (context) => _AnimatedToast(
        message: message,
        isError: isError,
        isTop: isTop,
        onDismiss: () {
          _currentToast?.remove();
          _currentToast = null;
        },
      ),
    );

    _currentToast = overlayEntry;
    overlay.insert(overlayEntry);
  }
}

class _AnimatedToast extends StatefulWidget {
  final String message;
  final bool isError;
  final bool isTop;
  final VoidCallback onDismiss;

  const _AnimatedToast({
    required this.message,
    required this.isError,
    required this.isTop,
    required this.onDismiss,
  });

  @override
  State<_AnimatedToast> createState() => _AnimatedToastState();
}

class _AnimatedToastState extends State<_AnimatedToast>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
      reverseDuration: const Duration(milliseconds: 250),
    );

    _slideAnimation = Tween<Offset>(
      begin: widget.isTop
          ? const Offset(0, -1)
          : const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);

    _controller.forward();

    /// 🔥 AUTO DISMISS WITH ANIMATION
    Future.delayed(const Duration(seconds: 2)).then((_) async {
      if (mounted) {
        await _controller.reverse();
        widget.onDismiss();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);

    /// 🔥 KEY FIX (KEYBOARD HANDLING)
    final keyboardHeight = media.viewInsets.bottom;

    return Positioned(
      top: widget.isTop ? media.padding.top + 16 : null,
      bottom: widget.isTop
          ? null
          : keyboardHeight + 20, // 🔥 moves above keyboard
      left: 16,
      right: 16,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Material(
            color: Colors.transparent,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.65),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: widget.isError
                          ? Colors.redAccent
                          : Colors.greenAccent,
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(
                        widget.isError
                            ? Icons.error_rounded
                            : Icons.check_circle_rounded,
                        color: widget.isError
                            ? Colors.redAccent
                            : Colors.greenAccent,
                        size: 22,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          widget.message,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}