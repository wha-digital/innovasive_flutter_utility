import 'package:intl/intl.dart';

extension NumX on num {
  /// Example:
  /// ```dart
  /// 1000.currency() // 1,000
  /// 1000.currency(decimalDigits: 2) // 1,000.00
  /// (1000.321).currency(decimalDigits: 2) // 1,000.32
  /// (1000.321).currency(decimalDigits: 0) // 1,000
  /// ```
  String currency({
    String customPattern = '#,##0.00',
    int decimalDigits = 0,
  }) {
    final checkValue = this - toInt();
    final valueDigit = checkValue.toStringAsFixed(decimalDigits);
    final newValue = num.parse(valueDigit);

    if (newValue == 0) {
      return NumberFormat.currency(
        decimalDigits: 0,
        customPattern: customPattern,
      ).format(this);
    }

    return NumberFormat.currency(
      decimalDigits: decimalDigits,
      customPattern: customPattern,
    ).format(this);
  }

  /// Example:
  /// ```dart
  /// 1.removeDecimalZero();        // 1
  /// 1.00.removeDecimalZero();     // 1
  /// 1.01.removeDecimalZero();     // 1.01
  /// 1.2340.removeDecimalZero();   // 1.234
  /// 1.203.removeDecimalZero();    // 1.203
  /// ```
  String removeDecimalZero() {
    final decimal = toString().substring(toString().indexOf('.') + 1);
    return toStringAsFixed(truncateToDouble() == this ? 0 : decimal.length);
  }

  /// Example:
  /// ```dart
  /// 1.removeDecimalZeroAndFixed(2);        // 1
  /// 1.00.removeDecimalZeroAndFixed(2);     // 1
  /// 1.01.removeDecimalZeroAndFixed(2);     // 1.01
  /// 1.2340.removeDecimalZeroAndFixed(2);   // 1.23
  /// 1.203.removeDecimalZeroAndFixed(3);    // 1.203
  /// ```
  String removeDecimalZeroAndFixed(int fractionDigits) {
    return double.parse(toStringAsFixed(fractionDigits)).removeDecimalZero();
  }

  /// Example:
  /// ```dart
  /// 1.toHourAndMinute;        // 1 นาที
  /// 60.toHourAndMinute;       // 1 ชม.
  /// 65.toHourAndMinute;       // 1 ชม. 5 นาที
  /// 0.toHourAndMinute;        // ไม่มีเวลา
  /// -1.toHourAndMinute;       // ไม่มีเวลา
  /// ```
  String get toHourAndMinute {
    final hours = this ~/ 60;
    final minutes = this % 60;

    if (hours > 1 && minutes > 1) return '$hours ชม. $minutes นาที';
    if (hours > 1 && minutes == 0) return '$hours ชม.';
    if (hours == 0 && minutes > 1) return '$minutes นาที';
    return 'ไม่มีเวลา';
  }

  /// Example:
  /// ```dart
  /// 1.toMinuteAndSecond;        // 1 วินาที
  /// 60.toMinuteAndSecond;       // 1 นาที
  /// 65.toMinuteAndSecond;       // 1 นาที 5 วินาที
  /// 0.toMinuteAndSecond;        // ไม่มีเวลา
  /// -1.toMinuteAndSecond;       // ไม่มีเวลา
  /// ```
  String get toMinuteAndSecond {
    final minute = this ~/ 60;
    final sec = this % 60;

    if (minute > 1 && sec > 1) return '$minute นาที $sec วินาที';
    if (minute > 1 && sec == 0) return '$minute นาที';
    if (minute == 0 && sec > 1) return '$sec วินาที';
    return 'ไม่มีเวลา';
  }
}
