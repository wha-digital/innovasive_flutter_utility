import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  LocalStorage._();

  /// shared_preferences
  ///
  /// Ref. https://pub.dev/packages/shared_preferences
  ///
  static late SharedPreferences _prefs;

  /// Initialized status
  ///
  static bool _isInitialized = false;

  /// Operation log
  ///
  static _log(String message) {
    return log(message, name: 'LocalStorage');
  }

  /// Initialize storage.
  ///
  static Future<void> initialize() async {
    if (_isInitialized) {
      _log('Already initialized.');
      return;
    }

    _log('Initializing...');

    _prefs = await SharedPreferences.getInstance();
    await _prefs.reload();

    _isInitialized = true;

    _log('Initializing is completed.');
  }

  /// Check initialized status
  ///
  static bool _checkIsInitialized() {
    if (!_isInitialized) {
      _log('Please initialize first.');
    }

    return _isInitialized;
  }

  /// Set [key] with [value] into storage.
  ///
  static Future<void> write(String key, dynamic value) async {
    if (!_checkIsInitialized()) return;

    if (value is bool) await _prefs.setBool(key, value);
    if (value is String) await _prefs.setString(key, value);
    if (value is double) await _prefs.setDouble(key, value);
    if (value is int) await _prefs.setInt(key, value);
    if (value is List<String>) await _prefs.setStringList(key, value);

    _log('Write [$key]: $value');
  }

  /// Get value for given [key] in storage.
  ///
  static T? read<T>(String key) {
    if (!_checkIsInitialized()) return null;

    T? value = _prefs.get(key) as T?;

    _log('Read [$key]: $value');

    return value;
  }

  /// Delete value for given [key] in storage.
  ///
  static T? delete<T>(String key) {
    if (!_checkIsInitialized()) return null;

    T? value = _prefs.remove(key) as T?;

    _log('Delete [$key].');

    return value;
  }

  /// Clear all value in storage.
  ///
  static Future<bool> clear() async {
    if (!_checkIsInitialized()) return false;

    _log('Clearing...');

    final isSuccess = await _prefs.clear();

    if (isSuccess) {
      _log('Clearing is completed.');
    }

    return isSuccess;
  }
}
