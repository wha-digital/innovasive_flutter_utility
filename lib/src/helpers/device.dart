import 'dart:developer';
import 'dart:io';

import 'package:android_id/android_id.dart';
import 'package:device_info_plus/device_info_plus.dart';

class Device {
  Device._();

  /// device_info_plus
  ///
  /// Ref. https://pub.dev/packages/device_info_plus
  ///
  static final _deviceInfoPlugin = DeviceInfoPlugin();

  /// Operation log
  ///
  static _log(String message) {
    return log(message, name: 'Device');
  }

  /// Initialized status
  ///
  static bool _isInitialized = false;

  /// Initializing
  ///
  static Future<void> initialize({String? encryptionKey}) async {
    if (_isInitialized) {
      _log('Already initialized.');
      return;
    }

    _log('Initializing...');

    id = await _id;
    info = await _info;

    _isInitialized = true;
    _log('Initializing is completed.');

    _log('ID: $id');
    _log('Brand: ${info['brand']}');
    _log('Model: ${info['model']}');

    if (Platform.isAndroid) {
      _log('SDK: ${info['version']['sdkInt']}');
    }
  }

  /// Get Android Device's ID
  ///
  /// Note. Must use ID with non-advertising purpose only.
  /// Ref. https://pub.dev/packages/android_id
  ///
  static Future<String> get _androidId async {
    const androidId = AndroidId();

    final id = await androidId.getId();

    if (id == null) {
      return _deviceInfoPlugin.androidInfo.then((androidDeviceInfo) => androidDeviceInfo.id);
    }

    return id;
  }

  /// Get iOS Device's ID
  ///
  static Future<String> get _iosId => _deviceInfoPlugin.iosInfo.then((iosDeviceInfo) => iosDeviceInfo.identifierForVendor ?? 'unknown');

  /// Auto selecting devices'data using [Platform].
  ///
  static Map<String, dynamic> info = {};

  static Future<Map<String, dynamic>> get _info async {
    if (Platform.isAndroid) return _deviceInfoPlugin.androidInfo.then((androidDeviceInfo) => androidDeviceInfo.data);
    if (Platform.isIOS) return _deviceInfoPlugin.iosInfo.then((iosDeviceInfo) => iosDeviceInfo.data);
    return {};
  }

  /// Auto selecting device's id using [Platform].
  ///
  static String id = '';

  static Future<String> get _id async {
    if (Platform.isAndroid) return _androidId;
    if (Platform.isIOS) return _iosId;
    return 'unsupported';
  }
}
