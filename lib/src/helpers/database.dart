import 'dart:convert';
import 'dart:developer';

import 'package:hive_ce_flutter/hive_flutter.dart';

class Database {
  Database._();

  /// hive
  ///
  /// Ref. https://pub.dev/packages/hive
  ///
  static late LazyBox _db;
  static late LazyBox _secureDB;

  /// Operation log
  ///
  static _log(String message) {
    return log(message, name: 'Database');
  }

  /// Initialized status
  ///
  static bool _isInitialized = false;
  static String? _encryptionKey;

  /// Initializing
  ///
  static Future<void> initialize({String? encryptionKey}) async {
    if (_isInitialized) {
      _log('Already initialized.');
      return;
    }

    _log('Initializing...');
    await Hive.initFlutter();

    _db = await Hive.openLazyBox('db');

    if (encryptionKey != null && encryptionKey.isNotEmpty) {
      _encryptionKey = encryptionKey;
      _secureDB = await Hive.openLazyBox('_secureDB', encryptionCipher: HiveAesCipher(base64Url.decode(encryptionKey)));
    }

    _isInitialized = true;
    _log('Initializing is completed.');
  }

  /// Check is secure db is initialized.
  ///
  static void _checkSecure() {
    if (_encryptionKey == null) {
      _log('No `encryptionKey` is provide while initial.');
      throw Exception('No `encryptionKey` is provide while initial.');
    }
  }

  /// Generate new key
  ///
  static String generateKey() {
    return base64UrlEncode(Hive.generateSecureKey());
  }

  /// Write
  ///
  static Future<void> write(String key, dynamic value) async {
    await _db.put(key, value);
    _log('Write [$key]: $value');
  }

  /// Write secure
  ///
  static Future<void> writeSecure(String key, dynamic value) async {
    _checkSecure();

    await _secureDB.put(key, value);

    _log('Write secure [$key]: $value');
  }

  /// Read
  ///
  static Future<dynamic> read(String key) async {
    final value = await _db.get(key);

    _log('Read [$key]: $value');

    return value;
  }

  /// Read secure
  ///
  static Future<dynamic> readSecure(String key) async {
    _checkSecure();

    final value = await _secureDB.get(key);

    _log('Read secure [$key]: $value');

    return value;
  }

  /// Delete
  ///
  static Future<void> delete(String key) async {
    await _db.delete(key);

    _log('Delete [$key].');
  }

  /// Delete secure
  ///
  static Future<void> deleteSecure(String key) async {
    _checkSecure();

    await _secureDB.delete(key);

    _log('Delete secure [$key].');
  }

  /// Clear
  ///
  static Future<void> clear(String key) async {
    _log('Clearing...');

    await _db.clear();

    _log('Clearing is completed.');
  }

  /// Clear secure
  ///
  static Future<void> clearSecure(String key) async {
    _checkSecure();

    _log('Clearing secure...');

    await _secureDB.clear();

    _log('Clearing secure is completed.');
  }
}
