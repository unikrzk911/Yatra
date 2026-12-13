import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

/// Language names stored on the user profile, in display order.
const List<String> kSupportedLanguages = ['English', 'नेपाली'];

/// The app locale for a profile language name.
Locale localeForLanguage(String? language) =>
    language == 'नेपाली' ? const Locale('ne') : const Locale('en');

extension AppLocalizationsContext on BuildContext {
  /// Translated strings for the current locale: `context.l10n.someKey`.
  AppLocalizations get l10n => AppLocalizations.of(this);
}
