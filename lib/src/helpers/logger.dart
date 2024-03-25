import 'dart:io';

import 'package:logger/logger.dart';

void llog(dynamic message) {
  if (Platform.isIOS) Logger(printer: PrettyPrinter(methodCount: 0)).log(Level.debug, message);
  if (Platform.isAndroid) Logger(printer: PrettyPrinter(methodCount: 0)).log(Level.info, message);
}

void dlog(dynamic message) {
  if (Platform.isIOS) Logger(printer: PrettyPrinter(methodCount: 0)).log(Level.debug, message);
  if (Platform.isAndroid) Logger(printer: PrettyPrinter(methodCount: 0)).log(Level.debug, message);
}
