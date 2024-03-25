import 'dart:io';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

enum UrlLauncherHelperType { tel, mail, website, facebook, line, instagram, twitter }

enum UrlLauncherHelperMapApp { appleMap, googleMap }

class UrlLauncherHelper {
  UrlLauncherHelper._();

  static Future<void> handleOnLaunch({
    required UrlLauncherHelperType type,
    required String link,
    required VoidCallback onError,
  }) async {
    switch (type) {
      case UrlLauncherHelperType.tel:
        await launchPhoneCall(link, onError);
        break;
      case UrlLauncherHelperType.mail:
        await launchMailTo(link, onError);
        break;
      case UrlLauncherHelperType.facebook:
        await launchFB(link, onError);
        break;
      case UrlLauncherHelperType.line:
        await launchLine(link, onError);
        break;
      default:
        await launchWebUrl(url: link, onError: onError);
        break;
    }
  }

  static Future<bool> canLaunchUrlCheck(String url) async {
    final String scheme = Uri.tryParse(url)?.scheme ?? 'https';
    final String? host = Uri.tryParse(url)?.host;
    final String? path = Uri.tryParse(url)?.path;

    final uri = getUri(
      scheme: scheme,
      host: host,
      path: path,
    );

    if (url.isEmpty) return false;

    return await canLaunchUrl(uri);
  }

  static Future<bool> canLaunchUrlStringCheck(String url) async {
    if (url.isEmpty) return false;

    return await canLaunchUrlString(url);
  }

  static Future<void> launchPhoneCall(
    String telNumber,
    VoidCallback onError,
  ) async {
    final uri = getUri(scheme: 'tel', path: telNumber);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      onError();
      throw 'Could not launch $telNumber';
    }
  }

  static Future<void> launchMailTo(
    String mail,
    VoidCallback onError,
  ) async {
    final uri = getUri(scheme: 'mailto', path: mail);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      onError();
      throw 'Could not mail to $mail';
    }
  }

  static Future<void> launchLine(
    String lineId,
    VoidCallback onError,
  ) async {
    if (lineId.contains('https://line.me') || lineId.contains('http://line.me')) {
      await launchWebUrl(url: lineId, onError: onError);
    } else {
      final lineUrl = 'https://line.me/ti/p/~$lineId';
      final uri = getUri(scheme: 'https', path: lineUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
      } else {
        onError();
        throw 'Could not open line id: $lineId';
      }
    }
  }

  static Future<void> launchFB(
    String url,
    VoidCallback onError,
  ) async {
    await launchWebUrl(url: url, onError: onError);
  }

  static Future<void> launchWebUrl({
    required String url,
    required VoidCallback onError,
  }) async {
    final String? host = Uri.tryParse(url)?.host;
    final String? path = Uri.tryParse(url)?.path;

    final uri = getUri(
      scheme: 'https',
      host: host,
      path: path,
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } else {
      onError();
      throw 'There was a problem to open the url: $url';
    }
  }

  static Future<void> launchWebUrlString({
    required String url,
    required VoidCallback onError,
  }) async {
    if (await canLaunchUrlString(url)) {
      await launchUrlString(
        url,
        mode: LaunchMode.externalApplication,
      );
    } else {
      onError();
    }
  }

  static Uri getUri({
    required String scheme,
    String? host,
    String? path,
  }) {
    final Uri uri = Uri(
      scheme: scheme,
      path: path,
      host: host,
    );
    return uri;
  }

  static Future<void> launchMap({
    required String lat,
    required String lng,
    required UrlLauncherHelperMapApp mapApp,
    VoidCallback? onError,
  }) async {
    String url = '';

    if (Platform.isIOS && mapApp == UrlLauncherHelperMapApp.appleMap) {
      url = 'https://maps.apple.com/?daddr=$lat,$lng';
    } else {
      url = 'https://maps.google.com/?q=$lat,$lng';
    }

    if (await UrlLauncherHelper.canLaunchUrlStringCheck(url)) {
      await UrlLauncherHelper.launchWebUrlString(
          url: url,
          onError: () {
            onError?.call();
          });
    } else {
      onError?.call();
    }
  }
}
