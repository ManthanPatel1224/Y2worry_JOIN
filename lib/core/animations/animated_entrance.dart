import 'package:flutter/material.dart';

import 'animation_config.dart';

class AnimatedEntrance extends StatefulWidget {
  const AnimatedEntrance({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = AnimationConfig.normal,
    this.offset = const Offset(0, .08),
    this.scale = .96,
    this.curve = AnimationConfig.curve,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset offset;
  final double scale;
  final Curve curve;

  @override
  State<AnimatedEntrance> createState() => _AnimatedEntranceState();
}

class _AnimatedEntranceState extends State<AnimatedEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<double> _opacity;
  late final Animation<double> _scale;
  late final Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);

    final animation = CurvedAnimation(parent: _controller, curve: widget.curve);

    _opacity = Tween(begin: 0.0, end: 1.0).animate(animation);

    _scale = Tween(begin: widget.scale, end: 1.0).animate(animation);

    _offset = Tween(begin: widget.offset, end: Offset.zero).animate(animation);

    _runAnimation();
  }

  Future<void> _runAnimation() async {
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
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _offset,
        child: ScaleTransition(scale: _scale, child: widget.child),
      ),
    );
  }
}
