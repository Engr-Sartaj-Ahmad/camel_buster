import 'package:flutter/foundation.dart';

class DebugPrint {
  static void log(String message, {String tag = 'CAMEL'}) {
    if (kDebugMode) {
      debugPrint('[$tag] $message');
    }
  }

  static void api(String source, String endpoint, {dynamic data}) {
    if (kDebugMode) {
      debugPrint('[API][$source] $endpoint${data != null ? ' | Data: $data' : ''}');
    }
  }

  static void error(String message, {dynamic error, StackTrace? stackTrace}) {
    if (kDebugMode) {
      debugPrint('[ERROR] $message${error != null ? ' | $error' : ''}');
      if (stackTrace != null) debugPrint(stackTrace.toString());
    }
  }

  static void state(String provider, String action, {dynamic value}) {
    if (kDebugMode) {
      debugPrint('[STATE][$provider] $action${value != null ? ' | $value' : ''}');
    }
  }
}
