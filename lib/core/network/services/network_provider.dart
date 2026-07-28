import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

import 'network_service.dart';

class NetworkProvider extends ChangeNotifier {
  bool _isConnected = true;

  bool get isConnected => _isConnected;

  StreamSubscription? _subscription;

  NetworkProvider() {
    _initialize();
  }

  Future<void> _initialize() async {
    _isConnected = await NetworkService.instance.isConnected();

    notifyListeners();

    _subscription = NetworkService.instance.onConnectivityChanged.listen((
        result,
        ) {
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