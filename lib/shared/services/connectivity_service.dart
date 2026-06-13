import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../../core/utils/debug_print.dart';

class ConnectivityService {
  final Connectivity _connectivity;
  final _controller = StreamController<bool>.broadcast();
  StreamSubscription? _subscription;

  ConnectivityService(this._connectivity);

  Stream<bool> get onConnectivityChanged => _controller.stream;

  Future<bool> get isConnected async {
    final result = await _connectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }

  void startListening() {
    _subscription = _connectivity.onConnectivityChanged.listen((result) {
      final connected = result != ConnectivityResult.none;
      DebugPrint.log('Connection: $connected', tag: 'NETWORK');
      _controller.add(connected);
    });
  }

  void dispose() {
    _subscription?.cancel();
    _controller.close();
  }
}
