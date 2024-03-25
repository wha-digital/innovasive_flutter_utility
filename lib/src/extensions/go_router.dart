import 'package:go_router/go_router.dart';

extension GoRouterX on GoRouter {
  /// Repeat `pop` navigation until [expectedLocation] Example:
  ///
  /// ```dart
  /// GoRouter.of(context).popUntil('/');
  /// ```
  void popUntil(String expectedLocation) {
    while (location != expectedLocation) {
      if (!canPop()) break;

      pop();
    }
  }

  String get location {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch ? lastMatch.matches : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
