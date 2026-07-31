import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Stores the currently selected bottom navigation index.
final navigationIndexProvider = StateProvider<int>((ref) => 0);