import 'dart:io';
import 'dart:math';

import 'package:path/path.dart';

import '../../innovasive_flutter_utility.dart';

extension FileX on File {
  /// Example:
  /// ```dart
  /// final somefile = File(); // assume file name is hello.txt
  /// somefile.name // hello.txt
  /// ```
  /// thanks to: https://stackoverflow.com/a/50439988
  String get name {
    return basename(path);
  }

  /// Example:
  /// ```dart
  /// final somefile = File(); // assume file size is 101.42kb
  ///
  /// somefile.isSizeOver(100, FileSize.KB) // true
  /// somefile..isSizeOver(200, FileSize.KB)// false
  /// somefile.isSizeOver(1, FileSize.MB) // false
  /// ```
  Future<bool> isSizeOver(
    double size,
    FileSize fileSize,
  ) async {
    final bytes = await length();
    final fileSizeIndex = FileSize.values.indexOf(fileSize);

    if (bytes == 0) return false;

    var sizeIndex = (log(bytes) / log(1024)).floor();

    if (sizeIndex < fileSizeIndex) {
      return false;
    }

    if (sizeIndex > fileSizeIndex) {
      return true;
    }

    final actualSize = bytes / pow(1024, sizeIndex);

    if (actualSize > size) {
      return true;
    }

    return false;
  }

  /// Example:
  /// ```dart
  /// final somefile = File(); // assume file size is 101.42kb
  ///
  /// somefile.fileSizeString() // 101kb
  /// somefile.fileSizeString(decimals: 1) // 101.4kb
  /// somefile.fileSizeString(decimals: 2) // 101.42kb
  /// ```
  /// thanks to: https://stackoverflow.com/a/74568711
  Future<String> fileSizeString({int decimals = 0}) async {
    final bytes = await length();

    const suffixes = ["b", "kb", "mb", "gb", "tb"];

    if (bytes == 0) return '0${suffixes[0]}';

    var i = (log(bytes) / log(1024)).floor();

    return ((bytes / pow(1024, i)).toStringAsFixed(decimals)) + suffixes[i];
  }

  /// Example:
  /// ```dart
  ///
  /// ```
  static File? reFileName({
    required String oldFileNamePath,
    String? newFileNamePath,
  }) {
    try {
      final dir = dirname(oldFileNamePath);
      final newPath = join(dir, newFileNamePath ?? '${const Uuid().v4()}.jpg');

      return File(oldFileNamePath).renameSync(newPath);
    } catch (e) {
      return null;
    }
  }

  /// Example:
  /// ```dart
  ///
  /// ```
  static String fileSizeFormat({
    required int bytes,
    int decimals = 0,
  }) {
    if (bytes <= 0) return '0 KB';
    const suffixes = ["B", "KB", "MB", "GB", "TB"];
    var i = (log(bytes) / log(1024)).floor();
    return '${(bytes / pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}';
  }
}
