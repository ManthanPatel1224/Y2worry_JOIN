import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

import 'network_service.dart';

class NetworkProvider extends ChangeNotifier {
  final NetworkService _networkService;

  bool _isConnected = true;

  bool get isConnected => _isConnected;

  StreamSubscription<List<ConnectivityResult>>? _subscription;

  NetworkProvider(this._networkService) {
    _initialize();
  }

  Future<void> _initialize() async {
    _isConnected = await _networkService.isConnected();

    notifyListeners();

    _subscription = _networkService.onConnectivityChanged.listen((result) {
      final connected = !result.contains(ConnectivityResult.none);

      if (_isConnected != connected) {
        _isConnected = connected;
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}