import 'package:flutter/material.dart';

import 'animation_config.dart';

class ScaleIn extends StatefulWidget {
  const ScaleIn({
    super.key,
    required this.child,
    this.beginScale = .95,
    this.duration = AnimationConfig.normal,
    this.delay = Duration.zero,
    this.curve = AnimationConfig.curve,
  });

  final Widget child;
  final double beginScale;
  final Duration duration;
  final Duration delay;
  final Curve curve;

  @override
  State<ScaleIn> createState() => _ScaleInState();
}

class _ScaleInState extends State<ScaleIn> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);

    _scale = Tween<double>(
      begin: widget.beginScale,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));

    _startAnimation();
  }

  Future<void> _startAnimation() async {
    if (widget.delay > Duration.zero) {
      await Future.delayed(widget.delay);
    }

    if (mounted) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(scale: _scale, child: widget.child);
  }
}
