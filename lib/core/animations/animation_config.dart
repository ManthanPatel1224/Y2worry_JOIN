import 'package:flutter/material.dart';

class AnimationConfig {
  AnimationConfig._();

  /// Durations
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 350);
  static const Duration slow = Duration(milliseconds: 500);

  /// Delays
  static const Duration stagger = Duration(milliseconds: 80);

  /// Curves
  static const Curve curve = Curves.easeOutCubic;
}
