import 'package:flutter/widgets.dart';

import '../models/hazard_alert.dart';
import '../models/itinerary_booking.dart';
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

  String season(String value) => switch (value) {
    'Spring' => seasonSpring,
    'Monsoon' => seasonMonsoon,
    'Autumn' => seasonAutumn,
    'Winter' => seasonWinter,
    'Peak' => seasonPeak,
    _ => value,
  };

  String suitability(String value) => switch (value) {
    'Highly Suitable' => suitabilityHigh,
    'Suitable' => suitabilitySuitable,
    'Moderately Suitable' => suitabilityModerate,
    'Less Suitable' => suitabilityLess,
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
