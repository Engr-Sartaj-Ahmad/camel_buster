import 'dart:convert';
import 'package:hive/hive.dart';
import '../../core/utils/debug_print.dart';

class CacheService {
  static const String _boxName = 'api_cache';
  Box<String>? _box;
  bool _initialized = false;

  Future<void> init() async {
    try {
      _box = await Hive.openBox<String>(_boxName);
      _initialized = true;
      DebugPrint.log('Cache initialized', tag: 'CACHE');
    } catch (e) {
      _initialized = false;
      DebugPrint.error('Cache init failed', error: e);
    }
  }

  Future<void> set(String key, dynamic data, {Duration? ttl}) async {
    if (!_initialized || _box == null) return;
    final cacheEntry = {
      'data': data,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'ttl': ttl?.inMilliseconds,
    };
    await _box!.put(key, jsonEncode(cacheEntry));
    DebugPrint.log('Cached: $key', tag: 'CACHE');
  }

  T? get<T>(String key) {
    if (!_initialized || _box == null) return null;
    final raw = _box!.get(key);
    if (raw == null) return null;

    try {
      final entry = jsonDecode(raw) as Map<String, dynamic>;
      final timestamp = entry['timestamp'] as int;
      final ttl = entry['ttl'] as int?;

      if (ttl != null) {
        final age = DateTime.now().millisecondsSinceEpoch - timestamp;
        if (age > ttl) {
          _box!.delete(key);
          DebugPrint.log('Cache expired: $key', tag: 'CACHE');
          return null;
        }
      }

      DebugPrint.log('Cache hit: $key', tag: 'CACHE');
      return entry['data'] as T;
    } catch (_) {
      return null;
    }
  }

  Future<void> delete(String key) async {
    if (_initialized && _box != null) await _box!.delete(key);
  }

  Future<void> clear() async {
    if (_initialized && _box != null) await _box!.clear();
  }

  Future<void> close() async {
    if (_initialized && _box != null) await _box!.close();
  }
}
