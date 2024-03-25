import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/local_storage_key.dart';
import 'local_storage.dart';

class SecureStorage {
  SecureStorage._();

  /// flutter_secure_storage
  ///
  /// Ref. https://pub.dev/packages/flutter_secure_storage
  ///
  static const _secureStorage = FlutterSecureStorage();

  /// Operation log
  ///
  static _log(String message) {
    return log(message, name: 'SecureStorage');
  }

  /// Initialized status
  ///
  static bool _isInitialized = false;

  /// Initialize secure storage and check if 1st time using [SharedPreferences]
  /// when 1st time is detected then all old data must be deleted.
  ///
  static Future<void> initialize() async {
    if (_isInitialized) {
      _log('Secure storage is already initialized.');
      return;
    }

    _log('Initializing...');

    await LocalStorage.initialize();

    _isInitialized = true;

    final bool firstTimeUse = LocalStorage.read<bool>(LocalStorageKey.IS_USE_SECURE_STORAGE_FIRST_TIME.name) ?? true;

    if (firstTimeUse) {
      _log('First time use detected.');
      _log('Start auto clearing when first time use...');
      await _secureStorage.deleteAll();
      await LocalStorage.write(LocalStorageKey.IS_USE_SECURE_STORAGE_FIRST_TIME.name, false);
    }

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

  /// Write [value] for the given [key].
  ///
  static Future<void> write(String key, String value) async {
    if (!_checkIsInitialized()) return;

    await _secureStorage.write(key: key, value: value);

    _log('Write [$key]: [$value].');
  }

  /// Delete value for the given [key].
  ///
  static Future<void> delete(String key) async {
    if (!_checkIsInitialized()) return;

    await _secureStorage.delete(key: key);

    _log('Delete [$key].');
  }

  /// Return value for the given [key].
  ///
  static Future<String?> read(String key) async {
    if (!_checkIsInitialized()) return null;

    try {
      final value = await _secureStorage.read(key: key);

      _log('Read [$key]: $value');

      return value;
    } on PlatformException catch (e) {
      /// Sometime old Android devices cause error then we have to clear storage to restart.
      ///
      _log('PlatformException: ${e.message}');
      _log('Start auto clearing when error...');

      await clear();
      return null;
    }
  }

  /// Return all values.
  ///
  static Future<Map<String, String>> readAll() async {
    if (!_checkIsInitialized()) return {};

    try {
      final results = await _secureStorage.readAll();

      _log('Read all:');

      for (final r in results.entries) {
        _log('[${r.key}]: ${r.value}');
      }

      return results;
    } on PlatformException catch (e) {
      /// Sometime old Android devices cause error then we have to clear storage to restart.
      ///
      _log('PlatformException: ${e.message}');
      _log('Start auto clearing when error...');

      await clear();
      return {};
    }
  }

  /// Detele all values.
  ///
  static Future<void> clear() async {
    if (!_checkIsInitialized()) return;

    await _secureStorage.deleteAll();

    _log('Clearing is completed.');
  }
}
