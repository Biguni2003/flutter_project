import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkService {
  final Connectivity _connectivity = Connectivity();

  // STREAM to listen network changes
  Stream<ConnectivityResult> get networkStatus =>
      _connectivity.onConnectivityChanged;

  // CHECK current status
  Future<ConnectivityResult> checkConnection() async {
    return await _connectivity.checkConnectivity();
  }
}
