import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Saves read flags so they survive an app restart.
class ReadStore {
  static const _key = 'read_flags';
  final _prefs = SharedPreferencesAsync();

  Future<Map<String, bool>> load() async {
    final raw = await _prefs.getString(_key);
    if (raw == null) return {};
    return Map<String, bool>.from(jsonDecode(raw) as Map);
  }

  Future<void> save(Map<String, bool> flags) =>
      _prefs.setString(_key, jsonEncode(flags));
}
