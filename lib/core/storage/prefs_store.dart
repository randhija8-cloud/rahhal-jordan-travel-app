import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Tiny key-value store used by the repositories to persist data on device.
///
/// It is a singleton wrapping `SharedPreferences`. When [init] has not been
/// called (for example in plain unit tests) it silently falls back to an
/// in-memory map, so repositories never need to care.
class PrefsStore {
  PrefsStore._internal();
  static final PrefsStore _instance = PrefsStore._internal();
  factory PrefsStore() => _instance;

  SharedPreferences? _prefs;
  final Map<String, Object> _memory = {};

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  String? getString(String key) {
    final p = _prefs;
    return p != null ? p.getString(key) : _memory[key] as String?;
  }

  Future<void> setString(String key, String value) async {
    _memory[key] = value;
    await _prefs?.setString(key, value);
  }

  bool getBool(String key, {bool fallback = false}) {
    final p = _prefs;
    final value = p != null ? p.getBool(key) : _memory[key] as bool?;
    return value ?? fallback;
  }

  Future<void> setBool(String key, bool value) async {
    _memory[key] = value;
    await _prefs?.setBool(key, value);
  }

  List<String> getStringList(String key) {
    final p = _prefs;
    if (p != null) return p.getStringList(key) ?? <String>[];
    final value = _memory[key];
    return value is List<String> ? List<String>.from(value) : <String>[];
  }

  Future<void> setStringList(String key, List<String> value) async {
    _memory[key] = List<String>.from(value);
    await _prefs?.setStringList(key, value);
  }

  /// Reads a JSON value (map or list) saved with [setJson].
  Object? getJson(String key) {
    final raw = getString(key);
    if (raw == null || raw.isEmpty) return null;
    try {
      return jsonDecode(raw);
    } catch (_) {
      return null;
    }
  }

  Future<void> setJson(String key, Object value) =>
      setString(key, jsonEncode(value));

  Future<void> remove(String key) async {
    _memory.remove(key);
    await _prefs?.remove(key);
  }
}
