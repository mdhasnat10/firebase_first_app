import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';

class AnalyticsRouteObserver extends NavigatorObserver {
  AnalyticsRouteObserver();

  void _sendScreenView(Route<dynamic> route) {
    final String? screenName = route.settings.name;
    if (screenName != null) {
      // Using the recommended event name 'screen_view'
      FirebaseAnalytics.instance.logScreenView(
        screenClass: screenName,
        screenName: screenName,
      );
    }
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _sendScreenView(route);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    _sendScreenView(route);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    _sendScreenView(newRoute!);
  }
}

