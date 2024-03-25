import 'package:package_info_plus/package_info_plus.dart';

class PackageInfoHelper {
  PackageInfoHelper._();
  static PackageInfo? packageInfo;

  static Future<void> init() async {
    packageInfo = await PackageInfo.fromPlatform();
  }

  static String get appName => packageInfo?.appName ?? '';

  static String get version => packageInfo?.version ?? '0.0.0';

  static String get buildNumber => packageInfo?.buildNumber ?? '0';

  static String get buildSignature => packageInfo?.buildSignature ?? '';

  static String get installerStore => packageInfo?.installerStore ?? '';
}
