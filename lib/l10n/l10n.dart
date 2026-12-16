import 'package:flutter/widgets.dart';

import '../models/hazard_alert.dart';
import '../models/itinerary_booking.dart';
import '../services/season_service.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

/// Language names stored on the user profile, in display order.
const List<String> kSupportedLanguages = ['English', 'नेपाली'];

/// The app locale for a profile language name.
Locale localeForLanguage(String? language) =>
    language == 'नेपाली' ? const Locale('ne') : const Locale('en');

/// Strings for code without a BuildContext (services, models).
///
/// Follows the app locale via [useAppLocale]; English until the app builds,
/// which is also what unit tests see.
AppLocalizations appL10n = lookupAppLocalizations(const Locale('en'));

/// Points [appL10n] at [locale] and returns it, for `MaterialApp.locale`.
Locale useAppLocale(Locale locale) {
  appL10n = lookupAppLocalizations(locale);
  return locale;
}

extension AppLocalizationsContext on BuildContext {
  /// Translated strings for the current locale: `context.l10n.someKey`.
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Translated labels for values that are stored in English (Firestore,
/// navigation arguments). The stored value itself never changes.
extension StoredValueLabels on AppLocalizations {
  String touristType(String value) => switch (value) {
    'Domestic Tourist' => touristTypeDomestic,
    'International Tourist' => touristTypeInternational,
    _ => value,
  };

  String travelType(String value) => switch (value) {
    'Solo' => travelTypeSolo,
    'Group' => travelTypeGroup,
    _ => value,
  };

  String season(Season value) => switch (value) {
    Season.spring => seasonSpring,
    Season.monsoon => seasonMonsoon,
    Season.autumn => seasonAutumn,
    Season.winter => seasonWinter,
  };

  String suitability(Suitability value) => switch (value) {
    Suitability.high => suitabilityHigh,
    Suitability.suitable => suitabilitySuitable,
    Suitability.moderate => suitabilityModerate,
    Suitability.less => suitabilityLess,
  };

  String transport(String value) => switch (value) {
    'Bus' => transportBus,
    'Local Bus' => transportLocalBus,
    'Flight' => transportFlight,
    'Jeep' => transportJeep,
    'Motorbike' => transportMotorbike,
    'Private Vehicle' => transportPrivateVehicle,
    'Trek' => transportTrek,
    'Walking' => transportWalking,
    'Taxi' => transportTaxi,
    _ => value,
  };

  String hazardType(HazardType type) => switch (type) {
    HazardType.landslide => hazardLandslide,
    HazardType.flood => hazardFlood,
    HazardType.roadBlock => hazardRoadBlock,
    HazardType.other => hazardOther,
  };

  String bookingStatus(BookingStatus status) => switch (status) {
    BookingStatus.pending => bookingStatusPending,
    BookingStatus.confirmed => bookingStatusConfirmed,
    BookingStatus.cancelled => bookingStatusCancelled,
    BookingStatus.completed => bookingStatusCompleted,
  };
}
