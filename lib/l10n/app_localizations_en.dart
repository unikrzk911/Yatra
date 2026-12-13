// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get homePlanTrip => 'Plan Trip';

  @override
  String get homeMyBookings => 'My Bookings';

  @override
  String get homeSos => 'SOS';

  @override
  String get homeOffline => 'Offline';

  @override
  String get bookingsTitle => 'My Bookings';

  @override
  String get bookingsEmptyTitle => 'No bookings yet';

  @override
  String get bookingsEmptyHint => 'Your booked itineraries will appear here.';

  @override
  String get bookingsPlanTripCta => 'Plan a Trip';

  @override
  String get bookingsDetailsTitle => 'Booking Details';

  @override
  String get bookingsCoordinator => 'Travel Coordinator';

  @override
  String get bookingsCoordinatorNotAssigned => 'Not assigned yet.';

  @override
  String get bookingsCoordinatorPending =>
      'Contact information will appear after your booking is reviewed.';

  @override
  String get adminTitle => 'Admin Frontend';

  @override
  String get adminDashboard => 'Dashboard';

  @override
  String get adminBookings => 'Booking Requests';

  @override
  String get sosTitle => 'Emergency Assistance';

  @override
  String get offlineTitle => 'Offline Access';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileLogout => 'Logout';
}
