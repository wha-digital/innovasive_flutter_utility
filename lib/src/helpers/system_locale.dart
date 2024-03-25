import 'dart:developer';
import 'dart:io';

import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import '../constants/local_storage_key.dart';
import 'local_storage.dart';

class SystemLocale {
  SystemLocale._();

  /// Operation log
  ///
  static _log(String message) {
    return log(message, name: 'SystemLocale');
  }

  /// Initialize
  ///
  static Future<void> initialize({String defaultLocale = 'TH'}) async {
    _log('Initializing...');

    await initializeDateFormatting();

    SystemLocale.set(defaultLocale);

    final localeKey = Platform.localeName.split('_');

    var languageCode = defaultLocale;

    if (localeKey.first == 'th') languageCode = 'TH';
    if (localeKey.first == 'en') languageCode = 'EN';
    if (localeKey.first == 'zh') languageCode = 'CN';
    if (localeKey.first == 'ja') languageCode = 'JP';

    await LocalStorage.write(LocalStorageKey.LANGUAGE_CODE.name, languageCode);

    _log('Initializing is comleted.');
  }

  /// Set system locale
  ///
  static void set(String locale) {
    Intl.defaultLocale = locale;

    _log('System locale is set to [$locale].');
  }
}
