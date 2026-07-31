typedef RefreshCallback = Future<void> Function();

class RefreshService {
  RefreshCallback? _callback;

  /// Registers the refresh callback of the currently active screen.
  void register(RefreshCallback callback) {
    _callback = callback;
  }

  /// Removes the registered callback.
  void unregister() {
    _callback = null;
  }

  /// Executes the registered refresh callback.
  Future<void> refresh() async {
    await _callback?.call();
  }
}