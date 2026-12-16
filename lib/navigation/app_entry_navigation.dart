import 'package:flutter/material.dart';

import '../screens/admin/admin_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/tourist_type_setup_screen.dart';
import '../screens/home/home_screen.dart';
import '../services/app_entry.dart';

/// The one place that turns an [AppEntry] into a screen.
///
/// Every post-authentication navigation in the app (splash, login, tourist-type
/// setup, signup and session expiry) routes through [goToAppEntry] so the
/// role rules live here and nowhere else.
///
/// The role decision itself is [resolveAppEntry]; this file only performs the
/// navigation, which is why it is the only file allowed to know that an admin
/// lands on the admin root.
class AppEntryNavigation {
  const AppEntryNavigation._();

  /// The screen that represents [entry].
  static Widget screenFor(AppEntry entry) {
    switch (entry) {
      case AppEntry.signedOut:
        return const LoginScreen();

      case AppEntry.touristOnboarding:
        return const TouristTypeSetupScreen();

      case AppEntry.touristHome:
        return const HomeScreen();

      case AppEntry.adminRoot:
        return const AdminScreen();
    }
  }

  /// Navigates to [entry].
  ///
  /// [replaceAll] clears the back stack, which is what authentication and
  /// session changes need: after signing in there must be no route that returns
  /// to the login screen.
  static Future<void> goToAppEntry(
    BuildContext context,
    AppEntry entry, {
    bool replaceAll = true,
  }) {
    final navigator = Navigator.of(context);
    final route = MaterialPageRoute<void>(builder: (_) => screenFor(entry));

    if (replaceAll) {
      return navigator.pushAndRemoveUntil<void>(route, (route) => false);
    }

    return navigator.pushReplacement(route);
  }
}
