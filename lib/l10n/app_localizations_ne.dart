// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

  @override
  String get homePlanTrip => 'यात्रा योजना';

  @override
  String get homeMyBookings => 'मेरा बुकिङहरू';

  @override
  String get homeSos => 'आपतकाल';

  @override
  String get homeOffline => 'अफलाइन';

  @override
  String get bookingsTitle => 'मेरा बुकिङहरू';

  @override
  String get bookingsEmptyTitle => 'कुनै बुकिङ छैन';

  @override
  String get bookingsEmptyHint =>
      'तपाईंका बुक गरिएका यात्रा योजनाहरू यहाँ देखिनेछन्।';

  @override
  String get bookingsPlanTripCta => 'यात्रा योजना बनाउनुहोस्';

  @override
  String get bookingsDetailsTitle => 'बुकिङ विवरण';

  @override
  String get bookingsCoordinator => 'ट्राभल कोर्डिनेटर';

  @override
  String get bookingsCoordinatorNotAssigned => 'अझै तोकिएको छैन।';

  @override
  String get bookingsCoordinatorPending =>
      'तपाईंको बुकिङ समीक्षा पछि सम्पर्क जानकारी देखिनेछ।';

  @override
  String get adminTitle => 'प्रशासक';

  @override
  String get adminDashboard => 'ड्यासबोर्ड';

  @override
  String get adminBookings => 'बुकिङ अनुरोधहरू';

  @override
  String get sosTitle => 'आपतकालीन सहायता';

  @override
  String get offlineTitle => 'अफलाइन पहुँच';

  @override
  String get profileTitle => 'प्रोफाइल';

  @override
  String get profileLogout => 'लगआउट';
}
