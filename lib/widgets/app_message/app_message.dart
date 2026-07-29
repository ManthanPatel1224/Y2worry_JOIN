import 'dart:async';

import 'package:flutter/material.dart';

import 'app_message_type.dart';
import 'app_message_widget.dart';

class AppMessage {
  AppMessage._();

  static OverlayEntry? _overlayEntry;
  static AnimationController? _controller;
  static Timer? _timer;

  static const Duration _animationDuration = Duration(milliseconds: 280);
  static const Duration _displayDuration = Duration(seconds: 3);

  static void success(BuildContext context, String message) {
    _show(context, message, AppMessageType.success);
  }

  static void error(BuildContext context, String message) {
    _show(context, message, AppMessageType.error);
  }

  static void warning(BuildContext context, String message) {
    _show(context, message, AppMessageType.warning);
  }

  static void info(BuildContext context, String message) {
    _show(context, message, AppMessageType.info);
  }

  static void hide() {
    _timer?.cancel();
    _timer = null;

    if (_controller == null) {
      _removeOverlay();
      return;
    }

    _controller!.reverse().whenComplete(_removeOverlay);
  }

  static void _show(BuildContext context, String message, AppMessageType type) {
    hide();

    final overlay = Overlay.of(context);

    _controller = AnimationController(
      vsync: Navigator.of(context),
      duration: _animationDuration,
    );

    _overlayEntry = OverlayEntry(
      builder: (_) {
        return Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: AppMessageWidget(
            message: message,
            type: type,
            animation: _controller!,
            onClose: hide,
          ),
        );
      },
    );

    overlay.insert(_overlayEntry!);

    _controller!.forward();

    _timer = Timer(_displayDuration, hide);
  }

  static void _removeOverlay() {
    _timer?.cancel();
    _timer = null;

    _overlayEntry?.remove();
    _overlayEntry = null;

    _controller?.dispose();
    _controller = null;
  }
}
