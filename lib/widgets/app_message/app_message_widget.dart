import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'app_message_type.dart';

class AppMessageWidget extends StatelessWidget {
  const AppMessageWidget({
    super.key,
    required this.message,
    required this.type,
    required this.animation,
    this.onClose,
  });

  final String message;
  final AppMessageType type;
  final Animation<double> animation;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position:
              Tween<Offset>(
                begin: const Offset(0, -0.25),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Material(
              color: Colors.transparent,
              child: Container(
                decoration: BoxDecoration(
                  color: _backgroundColor,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.12),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: InkWell(
                  onTap: onClose,
                  borderRadius: BorderRadius.circular(18),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(.16),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(_icon, color: Colors.white, size: 22),
                        ),

                        const SizedBox(width: 14),

                        Expanded(
                          child: Text(
                            message,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              height: 1.35,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        InkWell(
                          onTap: onClose,
                          borderRadius: BorderRadius.circular(50),
                          child: const Padding(
                            padding: EdgeInsets.all(4),
                            child: Icon(
                              Icons.close,
                              color: Colors.white70,
                              size: 18,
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
      ),
    );
  }

  Color get _backgroundColor {
    switch (type) {
      case AppMessageType.success:
        return AppColors.success;

      case AppMessageType.error:
        return AppColors.error;

      case AppMessageType.warning:
        return AppColors.warning;

      case AppMessageType.info:
        return AppColors.primary;
    }
  }

  IconData get _icon {
    switch (type) {
      case AppMessageType.success:
        return Icons.check_circle_rounded;

      case AppMessageType.error:
        return Icons.error_rounded;

      case AppMessageType.warning:
        return Icons.warning_amber_rounded;

      case AppMessageType.info:
        return Icons.info_rounded;
    }
  }
}
