import 'package:flutter/material.dart';

import 'helpers/database.dart';
import 'helpers/device.dart';
import 'helpers/secure_storage.dart';
import 'helpers/system_locale.dart';

class InnovasiveFlutterUtility {
  static Future<void> initial({
    String? databaseEncryptionKey,
    String defaultLocale = 'TH',
  }) async {
    WidgetsFlutterBinding.ensureInitialized();

    await SecureStorage.initialize();
    await Database.initialize(encryptionKey: databaseEncryptionKey);
    await SystemLocale.initialize(defaultLocale: defaultLocale);
    await Device.initialize();
  }
}
