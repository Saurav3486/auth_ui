import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NavigationHelper {
  static const _lastRouteKey = 'last_route';

  /// Save the current route name (so we can return to it later if needed).
  static Future<void> saveLastRoute(String routeName) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_lastRouteKey, routeName);
  }

  /// Read last saved route
  static Future<String?> getLastRoute() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getString(_lastRouteKey);
  }

  /// Use this to navigate to a named route and save the current route before pushing.
  /// If `replace` is true, it will use pushReplacementNamed.
  static Future<void> pushNamed(BuildContext context, String routeName,
      {bool replace = false}) async {
    final current = ModalRoute.of(context)?.settings.name;
    if (current != null && current.isNotEmpty) {
      await saveLastRoute(current);
    }
    if (replace) {
      Navigator.of(context).pushReplacementNamed(routeName);
    } else {
      Navigator.of(context).pushNamed(routeName);
    }
  }

  /// Back handler used by the custom circular back button.
  /// - If Navigator can pop -> pop()
  /// - Otherwise, read saved last route and navigate there (replace current).
  /// - If no last route saved -> do nothing / maybe pop anyway.
  static Future<void> handleBack(BuildContext context) async {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
      return;
    }

    final last = await getLastRoute();
    if (last != null &&
        last.isNotEmpty &&
        last != ModalRoute.of(context)?.settings.name) {
      Navigator.of(context).pushReplacementNamed(last);
      return;
    }

    // As a fallback, just try to pop (no-op if not possible)
    if (Navigator.of(context).canPop()) Navigator.of(context).pop();
  }
}
