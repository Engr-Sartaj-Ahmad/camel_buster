import 'package:flutter/foundation.dart';
import '../../../../core/utils/debug_print.dart';

class LeaguesProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Future<void> loadLeagues() async {
    _isLoading = true;
    notifyListeners();

    DebugPrint.state('LeaguesProvider', 'loadLeagues');

    await Future.delayed(const Duration(milliseconds: 300));

    _isLoading = false;
    notifyListeners();
  }
}
