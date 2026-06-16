import 'package:faro/faro.dart';
import 'package:flutter/widgets.dart';

/// A [NavigatorObserver] that sends navigation events to Grafana Faro.
///
/// Tracks page views and route changes as Faro `events` and updates
/// the active view metadata so all subsequent telemetry is tagged
/// with the current screen name.
///
/// ### Setup with GoRouter
/// ```dart
/// GoRouter(
///   observers: [FaroNavigationObserver()],
///   routes: [...],
/// )
/// ```
///
/// ### Setup with MaterialApp
/// ```dart
/// MaterialApp(
///   navigatorObservers: [FaroNavigationObserver()],
///   ...
/// )
/// ```
class FaroNavigationObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _onNavigate(to: route, from: previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    _onNavigate(to: previousRoute, from: route);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    _onNavigate(to: newRoute, from: oldRoute);
  }

  void _onNavigate({required Route<dynamic>? to, required Route<dynamic>? from}) {
    final toName = to?.settings.name;
    Faro().setViewMeta(name: toName);
    Faro().pushEvent(
      'view_changed',
      attributes: {
        if (from?.settings.name != null) 'fromView': from!.settings.name!,
        if (toName != null) 'toView': toName,
      },
    );
  }
}
