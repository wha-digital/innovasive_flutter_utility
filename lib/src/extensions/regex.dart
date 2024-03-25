extension RegExpX on RegExp {
  /// Example:
  /// ```dart
  ///
  /// ```
  static RegExp get thAndENOnly => RegExp(r'[\u0E00-\u0E7Fa-zA-Z]');

  /// Example:
  /// ```dart
  ///
  /// ```
  static RegExp get enAndNumberOnly => RegExp(r'[a-zA-Z0-9]');

  /// Example:
  /// ```dart
  ///
  /// ```
  static RegExp get email => RegExp(r'^[a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*$');

  /// Example:
  /// ```dart
  ///
  /// ```
  static RegExp get thTelPhoneNumber => RegExp(r'(^0(((6|8|9)[0-9]{1}))[0-9]{7}$)');

  /// Example:
  /// ```dart
  ///
  /// ```
  static RegExp get thHomePhoneNumber => RegExp(r'(^0(2|3|4|5|7)[0-9]{7}$)');

  /// Example:
  /// ```dart
  ///
  /// ```
  static RegExp get thWithoutVowels => RegExp(r'[^\u0E00-\u0E2E]');
}
