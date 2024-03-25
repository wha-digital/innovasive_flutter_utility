import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';

import '../../innovasive_flutter_utility.dart';

class DevicePermission {
  DevicePermission._();

  ///
  /// Operation log
  ///
  static _log(String message) {
    return log(message, name: 'DevicePermission');
  }

  ///
  /// Request bluetooth access
  ///
  static Future<bool> requestBluetoothAccess() async {
    _log('Requesting bluetooth permission...');

    if (Platform.isAndroid) {
      final android = await DeviceInfoPlugin().androidInfo;

      // Android >= 12
      if (android.version.sdkInt > 30) {
        final results = <Permission, PermissionStatus>{};
        final result1 = await Permission.bluetoothConnect.request();
        final result2 = await Permission.bluetoothAdvertise.request();
        final result3 = await Permission.bluetoothScan.request();

        results[Permission.bluetoothConnect] = result1;
        results[Permission.bluetoothAdvertise] = result2;
        results[Permission.bluetoothScan] = result3;

        _log('Permission.bluetoothConnect: $result1');
        _log('Permission.bluetoothAdvertise: $result2');
        _log('Permission.bluetoothScan: $result3');

        if (results.containsValue(PermissionStatus.denied) || results.containsValue(PermissionStatus.permanentlyDenied)) {
          return false;
        }

        return true;
      }

      // Android <= 11
      final result = await Permission.bluetooth.request();
      _log('Permission.bluetooth.request: $result');
      return result == PermissionStatus.granted;
    }

    if (Platform.isIOS) {
      final result = await Permission.bluetooth.request();
      _log('Permission.bluetooth.request: $result');

      if (result != PermissionStatus.granted) return false;

      return true;
    }

    _log('This platform [${Platform.operatingSystem}] is not support.');
    return false;
  }

  ///
  /// Check is bluetooth access granted
  ///
  static Future<bool> isBluetoothGranted() async {
    _log('Checking is bluetooth granted...');

    if (Platform.isAndroid) {
      final android = await DeviceInfoPlugin().androidInfo;

      // Android >= 12
      if (android.version.sdkInt > 30) {
        final results = <Permission, bool>{};
        final isGranted1 = await Permission.bluetoothConnect.isGranted;
        final isGranted2 = await Permission.bluetoothAdvertise.isGranted;
        final isGranted3 = await Permission.bluetoothScan.isGranted;

        results[Permission.bluetoothConnect] = isGranted1;
        results[Permission.bluetoothAdvertise] = isGranted2;
        results[Permission.bluetoothScan] = isGranted3;

        _log('Permission.bluetoothConnect.isGranted: $isGranted1');
        _log('Permission.bluetoothAdvertise.isGranted: $isGranted2');
        _log('Permission.bluetoothScan.isGranted: $isGranted3');

        if (results.containsValue(false)) return false;
        return true;
      }

      // Android <= 11
      final isGranted = await Permission.bluetooth.isGranted;
      _log('Permission.bluetooth.isGranted: $isGranted');
      return isGranted;
    }

    if (Platform.isIOS) {
      final isGranted = await Permission.bluetooth.isGranted;
      _log('Permission.bluetooth.isGranted: $isGranted');
      return isGranted;
    }

    _log('This platform [${Platform.operatingSystem}] is not support.');
    return false;
  }

  ///
  /// Check is bluetooth permanently denied
  ///
  static Future<bool> isBluetoothPermanentlyDenied() async {
    _log('Checking is bluetooth permanently denied...');

    if (Platform.isAndroid) {
      final android = await DeviceInfoPlugin().androidInfo;

      // Android >= 12
      if (android.version.sdkInt > 30) {
        final results = <Permission, bool>{};
        final isPermanentlyDenied1 = await Permission.bluetoothConnect.isPermanentlyDenied;
        final isPermanentlyDenied2 = await Permission.bluetoothAdvertise.isPermanentlyDenied;
        final isPermanentlyDenied3 = await Permission.bluetoothScan.isPermanentlyDenied;

        results[Permission.bluetoothConnect] = isPermanentlyDenied1;
        results[Permission.bluetoothAdvertise] = isPermanentlyDenied2;
        results[Permission.bluetoothScan] = isPermanentlyDenied3;

        _log('Permission.bluetoothConnect.isPermanentlyDenied: $isPermanentlyDenied1');
        _log('Permission.bluetoothAdvertise.isPermanentlyDenied: $isPermanentlyDenied2');
        _log('Permission.bluetoothScan.isPermanentlyDenied: $isPermanentlyDenied3');

        if (results.containsValue(true)) return true;
        return false;
      }

      // Android <= 11
      final isPermanentlyDenied = await Permission.bluetooth.isPermanentlyDenied;
      _log('Permission.bluetooth.isPermanentlyDenied: $isPermanentlyDenied');
      return isPermanentlyDenied;
    }

    if (Platform.isIOS) {
      final isPermanentlyDenied = await Permission.bluetooth.isPermanentlyDenied;
      _log('Permission.bluetooth.isPermanentlyDenied: $isPermanentlyDenied');
      return isPermanentlyDenied;
    }

    _log('This platform [${Platform.operatingSystem}] is not support.');
    return false;
  }

  ///
  /// Request camera access
  ///
  static Future<bool> requestCameraAccess({
    VoidCallback? onPermissionLimited,
    VoidCallback? onPermissionDenied,
  }) async {
    try {
      _log('Requesting is camera access...');

      final status = await Permission.camera.request();

      _log('Permission.camera.request: $status');

      if (status.isDenied || status.isPermanentlyDenied) {
        onPermissionDenied?.call();
      }

      if (status.isLimited) {
        onPermissionLimited?.call();
      }

      return status.isGranted;
    } catch (e) {
      return false;
    }
  }

  ///
  /// Check is location access granted
  ///
  static Future<bool> isAccessLocationGranted() async {
    return await Permission.locationWhenInUse.request().isGranted;
  }

  ///
  /// Check is gallery access granted
  ///
  static Future<bool> isGalleryGranted() async {
    _log('Checking is gallery granted...');

    if (Platform.isIOS) {
      final status = await Permission.photos.status;

      _log('Permission.photos.request: $status');

      return status.isGranted || status.isLimited;
    }

    if (Platform.isAndroid) {
      final android = await DeviceInfoPlugin().androidInfo;

      if (android.version.sdkInt >= 33) {
        // * NOTE: waiting for lib handle with Granular media permissions access
        // * [https://developer.android.com/about/versions/13/behavior-changes-13#granular-media-permissions]
        final status = await Permission.photos.status;

        _log('Permission.photos.request: $status');

        return status.isGranted || status.isLimited;
      }

      final status = await Permission.storage.status;

      _log('Permission.storage.request: $status');

      return status.isGranted || status.isLimited;
    }

    return false;
  }

  ///
  /// Check is camera access granted
  ///
  static Future<bool> isCameraGranted() async {
    _log('Checking is gallery granted...');
    final isGranted = await Permission.camera.isGranted;
    _log('Permission.camera.isGranted: $isGranted');
    return isGranted;
  }

  ///
  /// Request gallery access
  ///
  static Future<bool> requestGalleryAccess({
    VoidCallback? onPermissionLimited,
    VoidCallback? onPermissionDenied,
  }) async {
    try {
      _log('Requesting gallery access...');

      if (Platform.isIOS) {
        final status = await Permission.photos.request();

        _log('Permission.photos.request: $status');

        if (status.isDenied || status.isPermanentlyDenied) {
          onPermissionDenied?.call();
        }
        if (status.isLimited) {
          onPermissionLimited?.call();
        }

        return status.isGranted || status.isLimited;
      }

      if (Platform.isAndroid) {
        final android = await DeviceInfoPlugin().androidInfo;

        if (android.version.sdkInt >= 33) {
          // * NOTE: waiting for lib handle with Granular media permissions access
          // * [https://developer.android.com/about/versions/13/behavior-changes-13#granular-media-permissions]

          final status = await Permission.photos.request();

          _log('Permission.photos.request: $status');

          if (status.isDenied || status.isPermanentlyDenied) {
            onPermissionDenied?.call();
          }
          if (status.isLimited) {
            onPermissionLimited?.call();
          }

          return status.isGranted || status.isLimited;
        }

        final status = await Permission.storage.request();

        _log('Permission.storage.request: $status');

        if (status.isDenied) {
          onPermissionDenied?.call();
        }
        if (status.isLimited) {
          onPermissionLimited?.call();
        }

        return status.isGranted || status.isLimited;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  ///
  /// Check is notification access granted
  ///
  static Future<bool> isNotificationGranted({
    VoidCallback? onPermissionLimited,
    VoidCallback? onPermissionDenied,
  }) async {
    try {
      _log('Checking is notification granted...');

      final status = await Permission.notification.request();

      _log('Permission.notification.request: $status');

      if (status.isDenied || status.isPermanentlyDenied) {
        onPermissionDenied?.call();
      }
      if (status.isLimited) {
        onPermissionLimited?.call();
      }

      return status.isGranted || status.isLimited;
    } catch (e) {
      return false;
    }
  }

  ///
  /// Request storage access
  ///
  static Future<bool> requestStorageAccess({
    VoidCallback? onPermissionLimited,
    VoidCallback? onPermissionDenied,
  }) async {
    try {
      _log('Requesting storage access...');

      if (Platform.isAndroid) {
        final android = await DeviceInfoPlugin().androidInfo;

        if (android.version.sdkInt >= 33) {
          _log('Android >= 13 storage access always allowed.');
          return true;
        }
      }

      final status = await Permission.storage.request();

      _log('Permission.storage.request: $status');

      if (status.isDenied) {
        onPermissionDenied?.call();
      }
      if (status.isLimited) {
        onPermissionLimited?.call();
      }

      return status.isGranted || status.isLimited;
    } catch (e) {
      return false;
    }
  }

  ///
  /// Check is storage access granted
  ///
  static Future<bool> isStorageGranted({
    VoidCallback? onPermissionDenied,
  }) async {
    try {
      _log('Checking is storage granted...');

      if (Platform.isAndroid) {
        final android = await DeviceInfoPlugin().androidInfo;

        if (android.version.sdkInt >= 33) {
          _log('Android >= 13 always allowed.');
          return true;
        }
      }

      final status = await Permission.storage.request();

      _log('Permission.storage.request: $status');

      if (status.isDenied || status.isPermanentlyDenied) {
        onPermissionDenied?.call();
      }

      return status.isGranted;
    } catch (_) {
      return false;
    }
  }
}
