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

  @override
  String get authEmailRequired => 'Email is required';

  @override
  String get authEmailInvalid => 'Enter a valid email address';

  @override
  String get authPasswordRequired => 'Password is required';

  @override
  String get authPasswordTooShort => 'Password must be at least 6 characters';

  @override
  String get authEmailAddressInvalid => 'The email address is invalid.';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get loginProfileLoadFailed =>
      'Login successful, but your profile could not be loaded.';

  @override
  String get loginInvalidCredential => 'Incorrect email or password.';

  @override
  String get loginUserNotFound => 'No account found with this email.';

  @override
  String get loginWrongPassword => 'Incorrect password.';

  @override
  String get loginUserDisabled => 'This account has been disabled.';

  @override
  String get loginFailed => 'Unable to log in.';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to continue planning your journey.';

  @override
  String get loginPasswordHint => 'Enter your password';

  @override
  String get loginForgotPassword => 'Forgot password?';

  @override
  String get loginSubmitting => 'Logging in...';

  @override
  String get loginButton => 'Login';

  @override
  String get loginNoAccount => 'Don\'t have an account?';

  @override
  String get loginSignUp => 'Sign Up';

  @override
  String get loginResetNeedsEmail =>
      'Enter your account email above, then tap again.';

  @override
  String loginResetSent(String email) {
    return 'If an account exists for $email, a reset link is on its way.';
  }

  @override
  String get loginResetFailed =>
      'Could not send the reset email. Please try again.';

  @override
  String get signupNameRequired => 'Full name is required';

  @override
  String get signupNameTooShort => 'Enter your full name';

  @override
  String get signupConfirmRequired => 'Confirm your password';

  @override
  String get signupPasswordMismatch => 'Passwords do not match';

  @override
  String signupVerificationSent(String email) {
    return 'Account created. We sent a verification link to $email. Please log in.';
  }

  @override
  String get signupCreated => 'Account created. Please log in.';

  @override
  String get signupEmailInUse => 'An account already exists with this email.';

  @override
  String get signupWeakPassword => 'The password is too weak.';

  @override
  String get signupNotEnabled =>
      'Email/password sign-up is not enabled in Firebase.';

  @override
  String get commonNetworkError =>
      'Network error. Please check your internet connection.';

  @override
  String get signupFailed => 'Unable to create account.';

  @override
  String get signupFailedRetry => 'Unable to create account. Please try again.';

  @override
  String get signupTitle => 'Create your account';

  @override
  String get signupSubtitle => 'Join Yatra and start planning your journey.';

  @override
  String get signupFullName => 'Full name';

  @override
  String get signupFullNameHint => 'Your full name';

  @override
  String get signupPasswordHint => 'At least 6 characters';

  @override
  String get signupConfirmPassword => 'Confirm password';

  @override
  String get signupConfirmHint => 'Re-enter your password';

  @override
  String get signupSubmitting => 'Creating Account...';

  @override
  String get signupButton => 'Create Account';

  @override
  String get signupHaveAccount => 'Already have an account?';

  @override
  String get signupLogIn => 'Log in';

  @override
  String get touristSetupSelectPrompt => 'Please select your tourist type.';

  @override
  String touristSetupSaveFailed(String error) {
    return 'Failed to save tourist type: $error';
  }

  @override
  String get touristSetupTitle => 'About You';

  @override
  String get touristTypeQuestion => 'What type of tourist are you?';

  @override
  String get touristTypeHelp =>
      'This helps Yatra personalize your travel experience.';

  @override
  String get touristTypeDomestic => 'Domestic Tourist';

  @override
  String get touristTypeDomesticHint => 'I am travelling within Nepal.';

  @override
  String get touristTypeInternational => 'International Tourist';

  @override
  String get touristTypeInternationalHint =>
      'I am visiting Nepal from another country.';

  @override
  String get commonContinue => 'Continue';

  @override
  String get welcomeTitle => 'Discover Nepal, One Journey at a Time.';

  @override
  String get welcomeSubtitle => 'Your journey through Nepal starts here.';

  @override
  String get commonStartPlanning => 'Start Planning';

  @override
  String get welcomeLogIn => 'Already have an account? Log in';

  @override
  String get commonPlanYourTrip => 'Plan Your Trip';

  @override
  String get planTripTitle => 'Let\'s plan your journey';

  @override
  String get planTripSubtitle =>
      'We\'ll help you create a personalized travel plan for Nepal.';

  @override
  String get planTripCardTitle => 'Personalized Travel Planning';

  @override
  String get planTripCardBody =>
      'Tell us about your journey, preferences, budget and travel style. Yatra will then recommend a suitable destination and travel plan.';

  @override
  String get splashTagline => 'Explore Nepal. Plan Your Journey.';

  @override
  String get homeProfile => 'Profile';

  @override
  String get homeExploreDestinations => 'Explore Destinations';

  @override
  String get homeExploreHint => 'Tap a destination to discover its packages';

  @override
  String get homeNoDestinations => 'No destinations are available right now.';

  @override
  String get homePopularPackages => 'Popular Packages';

  @override
  String get homePopularHint => 'Handpicked journeys across Nepal';

  @override
  String get homeNoPackages => 'No packages in this region yet.';

  @override
  String get homeTryAnother => 'Try another destination.';

  @override
  String get commonRetry => 'Retry';

  @override
  String get homeHeroTitle => 'Explore Nepal.\nPlan Your Journey.';

  @override
  String get homeHeroSubtitle =>
      'From the Everest trails to the jungles of Chitwan — build your perfect trip.';

  @override
  String get homePlanOwnTrip => 'Plan your own trip';

  @override
  String get homePlanOwnTripHint => 'Get a personalized plan for your journey';

  @override
  String homePackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count packages',
      one: '1 package',
    );
    return '$_temp0';
  }

  @override
  String commonDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get homeAllRegions => 'All';

  @override
  String get commonName => 'Name';

  @override
  String get commonPhone => 'Phone';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonNotSet => 'Not set';

  @override
  String get profileLogOut => 'Log Out';

  @override
  String get commonEmergencyContact => 'Emergency Contact';

  @override
  String get profileLoadFailed => 'Unable to load your profile.';

  @override
  String get profileEdit => 'Edit Profile';

  @override
  String get profileUpdated => 'Profile updated.';

  @override
  String get profileUpdateFailed =>
      'Unable to update profile. Please try again.';

  @override
  String get profileContactUpdated => 'Emergency contact updated.';

  @override
  String get profileContactUpdateFailed =>
      'Unable to update emergency contact. Please try again.';

  @override
  String get profileLanguageSaveFailed => 'Unable to save language preference.';

  @override
  String get profileLogOutTitle => 'Log out?';

  @override
  String get profileLogOutConfirm => 'Are you sure you want to log out?';

  @override
  String get profilePersonalInfo => 'Personal Info';

  @override
  String get profilePersonalInfoHint =>
      'Your account information is saved to your Yatra profile.';

  @override
  String get profileTravelPreferences => 'Travel Preferences';

  @override
  String get commonTouristType => 'Tourist Type';

  @override
  String get profileNotSetYet => 'Not set yet';

  @override
  String get profileNote => 'Note';

  @override
  String get profileTouristTypeNote =>
      'Your default tourist type is used to personalize pricing. Each planned trip keeps its own tourist type.';

  @override
  String get profileContactHint => 'Included in your SOS share message.';

  @override
  String get profileNoContact =>
      'No emergency contact saved. Add one so SOS can include it.';

  @override
  String get profileEditContact => 'Edit Emergency Contact';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileLanguageHint =>
      'Choose the app language. Some trip details are still shown in English.';

  @override
  String get profileYourStuff => 'Your Stuff';

  @override
  String get profileAdmin => 'Admin';

  @override
  String get profileAdminHint => 'Role-protected admin dashboard';

  @override
  String get profileAccount => 'Account';

  @override
  String get profileSignOutHint => 'Sign out of Yatra on this device.';

  @override
  String get profileDefaultName => 'Yatra traveler';

  @override
  String get commonSave => 'Save';

  @override
  String get sosPolice => 'Police';

  @override
  String get sosFire => 'Fire';

  @override
  String get sosAmbulance => 'Ambulance';

  @override
  String get sosTouristPolice => 'Tourist Police';

  @override
  String get sosProfileLoadFailed =>
      'Saved profile information could not be loaded. You can still share your current location.';

  @override
  String get sosLocationFailed =>
      'Could not read your location. Check location permissions and try again.';

  @override
  String get sosIntro =>
      'SOS never sends anything automatically. You review and share your location + emergency contact message below.';

  @override
  String get sosEmergencyNumbers => 'Emergency Numbers';

  @override
  String get sosCurrentLocation => 'Current Location';

  @override
  String get sosLocationNotAllowed =>
      'Location access is not allowed. Allow location permission for Yatra so SOS can pin where you are.';

  @override
  String get sosOpenSettings => 'Open Location Settings';

  @override
  String get sosShare => 'Share SOS Message';

  @override
  String get sosOpenMaps => 'Open My Location in Google Maps';

  @override
  String get sosLoadingContact => 'Loading emergency contact…';

  @override
  String get sosContactInProfile =>
      'You can add or update an emergency contact in Profile.';

  @override
  String get sosNoContact => 'No emergency contact saved yet.';

  @override
  String get sosNoContactHint =>
      'Add one in Profile so it is included in your SOS share message.';

  @override
  String sosCall(String name) {
    return 'Call $name';
  }

  @override
  String get sosLocating => 'Locating you…';

  @override
  String get sosNoLocationAccess => 'No location access.';

  @override
  String get sosLocationApprox =>
      'Could not pin your exact location. Share message will note this and still work.';

  @override
  String get sosLocated =>
      'Located. Your SOS message includes a Google Maps pin.';

  @override
  String sosDialFailed(String number) {
    return 'Could not open the dialer. Dial $number.';
  }

  @override
  String get offlineIntro =>
      'Your trips keep working without internet. Open Yatra once on a connection after booking, and your bookings, itineraries and trip progress are saved on this phone.';

  @override
  String get offlineComing => 'Coming with Offline Sync';

  @override
  String get offlineMaps => 'Offline Google Maps';

  @override
  String get offlineMapsHint =>
      'Download the Google Maps area for your destination so it works without a connection during an emergency or in remote areas.';

  @override
  String get offlineComingSoon => 'Coming soon';

  @override
  String get offlineSos => 'Offline SOS Data';

  @override
  String get offlineSosHint =>
      'Keep the last-known location and emergency contact cached so SOS guidance is available without a connection.';

  @override
  String get offlineWorksToday => 'What works today';

  @override
  String get offlineWorksMaps => 'Google Maps links open for legs you tap.';

  @override
  String get offlineWorksView =>
      'View in Google Maps from both itinerary review and booking details.';

  @override
  String get offlineWorksRoute =>
      'Route is generated offline, no connection needed.';

  @override
  String get offlineWorksTrips =>
      'My Bookings, day-by-day itineraries and the trip progress bar open offline. Status changes sync when you reconnect.';

  @override
  String get commonTryAgain => 'Try Again';

  @override
  String get bookingsLoadFailed =>
      'Could not load your bookings. Please try again.';

  @override
  String bookingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bookings',
      one: '1 booking',
    );
    return '$_temp0';
  }

  @override
  String commonTravelers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count travelers',
      one: '1 traveler',
    );
    return '$_temp0';
  }

  @override
  String get bookingUnavailable => 'This booking is no longer available.';

  @override
  String get bookingLoadFailed =>
      'Could not load this booking. Please try again.';

  @override
  String get bookingCancelFailed =>
      'Could not cancel this booking request. Please try again.';

  @override
  String get commonActionUnavailable =>
      'Could not open this action on the device.';

  @override
  String get bookingCancelTitle => 'Cancel Booking Request?';

  @override
  String get bookingCancelBody =>
      'Your pending booking request will be cancelled. The booking will remain in your booking history.';

  @override
  String get bookingKeep => 'Keep Booking';

  @override
  String get bookingCancel => 'Cancel Booking';

  @override
  String get bookingCancelled => 'Booking request cancelled.';

  @override
  String bookingReference(String code) {
    return 'Booking Reference: $code';
  }

  @override
  String get bookingTripSummary => 'Trip Summary';

  @override
  String get commonDestination => 'Destination';

  @override
  String get commonPackage => 'Package';

  @override
  String get commonTripDates => 'Trip Dates';

  @override
  String get commonTripType => 'Trip Type';

  @override
  String get commonDuration => 'Duration';

  @override
  String get commonTravelType => 'Travel Type';

  @override
  String get commonTravelersLabel => 'Travelers';

  @override
  String get commonAdults => 'Adults';

  @override
  String get commonChildren => 'Children';

  @override
  String get commonEstimatedCost => 'Estimated Trip Cost';

  @override
  String get commonTripRoute => 'Trip Route';

  @override
  String get commonGoing => 'Going';

  @override
  String get commonComingBack => 'Coming Back';

  @override
  String get commonItinerary => 'Itinerary';

  @override
  String bookingDaySummary(int day, String items) {
    return 'Day $day — $items';
  }

  @override
  String get commonLocalExplorationNote =>
      'Local exploration: use the transportation you selected in the Route Builder.';

  @override
  String get bookingStatusPending => 'Pending';

  @override
  String get bookingStatusConfirmed => 'Confirmed';

  @override
  String get bookingStatusCancelled => 'Cancelled';

  @override
  String get bookingStatusCompleted => 'Completed';

  @override
  String get reviewSubmitFailed =>
      'Could not submit your booking request. Please check your connection and try again.';

  @override
  String get reviewSubmitted => 'Booking request submitted.';

  @override
  String reviewSubmittedBody(String status) {
    return 'Status: $status\n\nA travel coordinator will be assigned after the booking is reviewed.';
  }

  @override
  String get reviewViewBooking => 'View Booking';

  @override
  String get reviewTitle => 'Review Your Trip';

  @override
  String get reviewSubtitle =>
      'Confirm the details below before submitting your trip booking request.';

  @override
  String get reviewTravelerCount => 'Traveler Count';

  @override
  String get reviewEstimateNote =>
      'This is an estimate based on the trip you planned. No payment is taken when you submit a booking request.';

  @override
  String get commonTransport => 'Transport';

  @override
  String get commonStay => 'Stay';

  @override
  String get commonActivities => 'Activities';

  @override
  String get reviewSelectedItinerary => 'Selected Itinerary';

  @override
  String get reviewSubmit => 'Submit Booking Request';

  @override
  String get commonRestDay => 'Rest / free time';

  @override
  String get datesSelect => 'Select date';

  @override
  String get datesTouristTypeMissing =>
      'Your tourist type is not set. Please log in again to complete your account setup.';

  @override
  String get datesProfileLoadFailed =>
      'Unable to load your profile. Please try again.';

  @override
  String get datesTitle => 'Travel Dates';

  @override
  String get datesQuestion => 'When are you travelling?';

  @override
  String get datesHint => 'Select your departure and return dates.';

  @override
  String get datesDepartureDate => 'Departure Date';

  @override
  String get datesDeparture => 'Departure';

  @override
  String get datesReturnDate => 'Return Date';

  @override
  String get datesReturn => 'Return';

  @override
  String datesTripDuration(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return 'Trip Duration: $_temp0';
  }

  @override
  String get datesSelectReturn => 'Now select your return date.';

  @override
  String get groupTitle => 'Travel Group';

  @override
  String get groupQuestion => 'How are you travelling?';

  @override
  String get groupHint => 'Tell us who you are travelling with.';

  @override
  String get travelTypeSolo => 'Solo';

  @override
  String get groupSoloHint => 'I am travelling alone';

  @override
  String get travelTypeGroup => 'Group';

  @override
  String get groupGroupHint => 'I am travelling with others';

  @override
  String get groupWho => 'Who is travelling?';

  @override
  String get groupAdultsHint => '18 years and above';

  @override
  String get groupChildrenHint => 'Under 18 years';

  @override
  String get ageUnder18 => 'Under 18';

  @override
  String get ageTitle => 'Traveller Ages';

  @override
  String get ageQuestionSolo => 'How old are you?';

  @override
  String get ageQuestionGroup => 'How old are the travellers?';

  @override
  String get ageHintSolo =>
      'Your age helps Yatra suggest a suitable travel pace and experience.';

  @override
  String get ageHintGroup =>
      'The ages of all travellers help Yatra calculate a suitable travel pace and duration for the whole group.';

  @override
  String get ageYourAge => 'Your Age';

  @override
  String ageAdultN(int n) {
    return 'Adult $n';
  }

  @override
  String ageChildN(int n) {
    return 'Child $n';
  }

  @override
  String get ageEnterAdult => 'Enter adult age';

  @override
  String get ageEnterChild => 'Enter child age';

  @override
  String get ageAdultInvalid => 'Adults must be 18 or older';

  @override
  String get ageChildInvalid => 'Children must be aged 1–17';

  @override
  String ageGroup(String group) {
    return 'Age group: $group';
  }

  @override
  String get touristTypeAsQuestion => 'Who are you travelling as?';

  @override
  String get touristTypeAsHint =>
      'Choose the option that best describes your trip.';

  @override
  String get touristTypeDomesticLong =>
      'I am travelling within Nepal as a domestic tourist.';

  @override
  String get budgetNotProvided => 'Not provided';

  @override
  String budgetYears(int age) {
    return '$age years';
  }

  @override
  String get budgetTitle => 'Travel Budget';

  @override
  String get budgetQuestion => 'What is your travel budget?';

  @override
  String get budgetHint =>
      'Enter the total amount you are comfortable spending on this trip.';

  @override
  String get budgetCurrency => 'Currency';

  @override
  String get budgetCurrencyNpr => 'NPR - Nepalese Rupee';

  @override
  String get budgetCurrencyUsd => 'USD - US Dollar';

  @override
  String get budgetCurrencyInr => 'INR - Indian Rupee';

  @override
  String get budgetCurrencyEur => 'EUR - Euro';

  @override
  String get budgetCurrencyGbp => 'GBP - British Pound';

  @override
  String get budgetDomesticNpr => 'Domestic tourists plan and pay in NPR.';

  @override
  String get budgetTotal => 'Total Budget';

  @override
  String get budgetEnterTotal => 'Enter your total budget';

  @override
  String get budgetInvalid => 'Enter a valid budget amount';

  @override
  String get budgetTripProfile => 'Trip Profile';

  @override
  String get budgetTouristType => 'Tourist type';

  @override
  String get budgetAge => 'Age';

  @override
  String get budgetTravellerAges => 'Traveller ages';

  @override
  String get budgetTravelType => 'Travel type';

  @override
  String get budgetTravellers => 'Travellers';

  @override
  String budgetPackageEstimate(String title, String total, String price) {
    return 'Estimated total for $title: $total (package NPR $price + transport + activities).';
  }

  @override
  String get destTitle => 'Choose Destination';

  @override
  String get destHeading => 'Choose Your Destination';

  @override
  String get destHint =>
      'Where would you like to journey in Nepal? Pick a destination and we\'ll tailor the rest of your trip around it.';

  @override
  String get destPopular => 'Popular Destinations';

  @override
  String get destTapHint => 'Tap a destination to select it.';

  @override
  String get destNone => 'No destinations available yet.';

  @override
  String destEstimate(String total) {
    return 'Estimated total for this trip: $total.';
  }

  @override
  String get destIncreaseBudget =>
      'Increase the budget above or choose a shorter trip.';

  @override
  String get commonTransportation => 'Transportation';

  @override
  String get commonContinueToRoute => 'Continue to Route Builder';

  @override
  String get transportHint =>
      'Choose from the transportation options available for your selected destination to plan your journey.';

  @override
  String get transportOptions => 'Available Options';

  @override
  String get transportOptionsHint => 'Tap an option to record your selection.';

  @override
  String get transportNone =>
      'No transportation options are available for this destination yet.';

  @override
  String get transportAvailable => 'Available';

  @override
  String get seasonSpring => 'Spring';

  @override
  String get seasonMonsoon => 'Monsoon';

  @override
  String get seasonAutumn => 'Autumn';

  @override
  String get seasonWinter => 'Winter';

  @override
  String get seasonPeak => 'Peak';

  @override
  String get suitabilityHigh => 'Highly Suitable';

  @override
  String get suitabilitySuitable => 'Suitable';

  @override
  String get suitabilityModerate => 'Moderately Suitable';

  @override
  String get suitabilityLess => 'Less Suitable';

  @override
  String seasonName(String season) {
    return '$season Season';
  }

  @override
  String get seasonTitle => 'Trip Overview';

  @override
  String get seasonHeading => 'Your Trip Overview';

  @override
  String get seasonIntro =>
      'Yatra has prepared your trip based on your selections. Review it before building your route.';

  @override
  String get seasonTravelDates => 'Travel dates';

  @override
  String get seasonTripDuration => 'Trip duration';

  @override
  String get seasonAges => 'Ages';

  @override
  String get seasonBudget => 'Budget';

  @override
  String get seasonAnalysis => 'Season Analysis';

  @override
  String get seasonCostOverview => 'Cost Overview';

  @override
  String get seasonAdvisory => 'Season Advisory';

  @override
  String get seasonEstimatedTotal => 'Estimated total';

  @override
  String seasonStayNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights',
      one: '1 night',
    );
    return 'Stay ($_temp0)';
  }

  @override
  String get seasonPricing => 'Seasonal pricing';

  @override
  String seasonPricingPeak(String season) {
    return '$season season: rooms, permits and transport typically cost the most. The estimate above is an average — actual prices may be higher.';
  }

  @override
  String seasonPricingOff(String season) {
    return '$season season: prices for stays and activities are generally easier on the budget. The estimate above is an average for reference.';
  }

  @override
  String get seasonDates => 'Dates';

  @override
  String get seasonLabel => 'Season';

  @override
  String get placesSuggested => 'Suggested Places';

  @override
  String get placesNone => 'No places available for this destination yet.';

  @override
  String placesEntryFee(String fee) {
    return 'Entry Fee: $fee';
  }

  @override
  String get placesFree => 'Free';

  @override
  String placesOpeningHoursValue(String hours) {
    return 'Opening Hours: $hours';
  }

  @override
  String get packageAbout => 'About this trip';

  @override
  String get packageAboutHint => 'A closer look at what this trip includes.';

  @override
  String get packageHighlights => 'Highlights';

  @override
  String get packageIncludedPlaces => 'Included Places';

  @override
  String get packagePlacesHint => 'Tap a place to see more details.';

  @override
  String get packagePlan => 'Plan This Package';

  @override
  String get packageDifficulty => 'Difficulty';

  @override
  String get packagePrice => 'Price';

  @override
  String get packageDomesticPrice => 'Domestic Price';

  @override
  String get packageInternationalPrice => 'International Price';

  @override
  String get placeAbout => 'About This Place';

  @override
  String get placeVisitorInfo => 'Visitor Information';

  @override
  String get placeOpeningHours => 'Opening Hours';

  @override
  String get placeHowToGet => 'How to Get There';

  @override
  String get placeRecommendedTrip => 'Recommended Trip';

  @override
  String get placeEntryFee => 'Entry Fee';

  @override
  String get placeEntryFeeDomestic => 'Entry Fee (Domestic)';

  @override
  String get placeEntryFeeInternational => 'Entry Fee (International)';

  @override
  String get boardLocalKathmandu =>
      'Explore Kathmandu and nearby Kathmandu Valley attractions without travelling to another city.';

  @override
  String get boardLocalPokhara =>
      'Explore Pokhara and nearby attractions without travelling to another city.';

  @override
  String get boardLocalChitwan =>
      'Explore Chitwan and nearby attractions without travelling to another city.';

  @override
  String get boardLocalGeneric =>
      'Explore local attractions without travelling to another destination.';

  @override
  String get boardPlacesKathmandu =>
      'Kathmandu Durbar Square, Swayambhunath, Pashupatinath, Boudhanath and more.';

  @override
  String get boardPlacesPokhara =>
      'Phewa Lake, Davis Falls, World Peace Pagoda, Sarangkot and more.';

  @override
  String get boardPlacesChitwan =>
      'Chitwan National Park, Sauraha, Rapti River, Tharu culture and more.';

  @override
  String get boardPlacesGeneric => 'Explore recommended local attractions.';

  @override
  String get boardTripTypeHint => 'Choose how you want to go and come back.';

  @override
  String get boardOneWay => 'One Way';

  @override
  String get boardOneWayHint => 'Travel to your destination only';

  @override
  String get boardRoundTrip => 'Round Trip';

  @override
  String get boardRoundTripHint => 'Plan your return journey too';

  @override
  String get boardAutoReturn => 'Automatic Return';

  @override
  String get boardCustomReturn => 'Custom Return';

  @override
  String get boardAutoReturnHint =>
      'Return using the reverse of your outgoing route.';

  @override
  String get boardCustomReturnHint =>
      'Choose different places to visit on your way back.';

  @override
  String get boardAutoReturnNote =>
      'Automatic return uses your outgoing route in reverse.';

  @override
  String get boardCustomReturnTitle => 'Custom Return Journey';

  @override
  String get boardUseAutomatic => 'Use Automatic';

  @override
  String boardReturningFrom(String dest) {
    return 'Returning from: $dest';
  }

  @override
  String boardReturningTo(String place) {
    return 'Returning to: $place';
  }

  @override
  String boardCurrentLocation(String place) {
    return 'Current location: $place';
  }

  @override
  String get boardWhereNext => 'Where do you want to go next?';

  @override
  String get boardChooseReturnNext => 'Choose next return destination';

  @override
  String get boardHowTravel => 'How will you travel?';

  @override
  String get boardChooseTransport => 'Choose transportation';

  @override
  String get boardAddReturn => 'Add to Return Journey';

  @override
  String boardContinueReturn(String place) {
    return 'Continue planning your return until you reach $place.';
  }

  @override
  String get boardYourReturn => 'Your Return Journey';

  @override
  String boardLegStay(String transport, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$transport • Stay: $_temp0';
  }

  @override
  String get boardRemove => 'Remove';

  @override
  String boardTooShort(int minimum, int days) {
    return 'This plan needs at least $minimum days, but your selected dates provide $days days.';
  }

  @override
  String get boardHowExplore => 'How will you explore locally?';

  @override
  String get boardHowExploreHint =>
      'Choose how you want to travel between the recommended local attractions.';

  @override
  String boardLocalTransport(String mode) {
    return 'Local transportation: $mode';
  }

  @override
  String get boardFrom => 'From';

  @override
  String get boardTo => 'To';

  @override
  String boardTransportLeg(String from, String to) {
    return 'Transportation: $from → $to';
  }

  @override
  String boardSelected(String value) {
    return 'Selected: $value';
  }

  @override
  String boardExploreLocally(String place) {
    return 'Explore $place Locally';
  }

  @override
  String get boardLocalSelected => 'Local Exploration Selected';

  @override
  String boardLocalSelectedHint(String place) {
    return 'Local exploration selected. Choose how you want to travel around $place.';
  }

  @override
  String get boardTravelInstead => 'Travel from another location instead';

  @override
  String get boardSelectStart => 'Select start';

  @override
  String get boardBoardingPoint => 'Boarding Point';

  @override
  String get boardWhereBegin => 'Where does your journey begin?';

  @override
  String get boardChooseStart => 'Choose where you want to start';

  @override
  String get boardStartHint =>
      'Choose a starting location and then build your journey one leg at a time.';

  @override
  String get boardChangeRoute => 'Change Route';

  @override
  String get boardChooseTransportTitle => 'Choose Transportation';

  @override
  String get boardChooseYourTransport => 'Choose Your Transportation';

  @override
  String boardExploringLocally(String place) {
    return 'You are exploring $place locally.';
  }

  @override
  String boardBuildRoute(String dest) {
    return 'Build your route to $dest and pick how you get there — every leg, your way.';
  }

  @override
  String get boardLocalOrTravel =>
      'Choose local exploration or travel here from another location.';

  @override
  String get boardOr => 'OR';

  @override
  String boardFromTo(String from, String dest) {
    return 'From $from to $dest.';
  }

  @override
  String get boardNextStop => 'Next stop';

  @override
  String get boardChooseNext => 'Choose next location';

  @override
  String get boardAddLeg => 'Add Route Leg';

  @override
  String get boardRemoveLeg => 'Remove Last Leg';

  @override
  String get boardStayDays => 'Stay / Exploration Days';

  @override
  String get boardStayDaysHint =>
      'How many days will you spend staying at each arrival on your route?';

  @override
  String get boardReturnJourney => 'Return Journey';

  @override
  String boardReturnRoute(String dest, String place) {
    return '$dest → $place.';
  }

  @override
  String boardLocalReady(String place, String mode) {
    return 'Local exploration of $place is ready. You will explore by $mode.';
  }

  @override
  String boardReached(String dest) {
    return 'You have reached $dest.';
  }

  @override
  String get boardReturnComplete => 'Return journey complete.';

  @override
  String boardExplorationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days of exploration',
      one: '1 day of exploration',
    );
    return '$_temp0';
  }

  @override
  String get boardCostSummary => 'Route Cost Summary';

  @override
  String get boardTransportTotal => 'Transport total';

  @override
  String get boardTripTotal => 'Estimated trip total';

  @override
  String get boardYourBudget => 'Your budget';

  @override
  String get recNoAttractions => 'No attractions are available to add.';

  @override
  String get recAddAttractionTitle => 'Add an attraction';

  @override
  String get recEditPlanTitle => 'Edit Trip Plan?';

  @override
  String get recEditPlanBody =>
      'You will return to the planning screens. Your saved itinerary edits are kept for this trip.';

  @override
  String get recStay => 'Stay';

  @override
  String get recEditPlan => 'Edit Trip Plan';

  @override
  String get recYourJourney => 'Your Journey';

  @override
  String get recRecommendedJourney => 'Your Recommended Journey';

  @override
  String get recIntro =>
      'This itinerary has been personalized from your trip preferences — destination, dates, budget and travel style.';

  @override
  String get recOverallSuitability => 'Overall Trip Suitability';

  @override
  String get recSuitabilityHint =>
      'A summary of how well this trip fits your selections.';

  @override
  String get recBudgetWarning => 'Budget Warning';

  @override
  String get recBudgetCheck => 'Budget Check';

  @override
  String get recSuitability => 'Suitability';

  @override
  String get recTravelRoute => 'Your Travel Route';

  @override
  String recLocalExplorationIn(String dest) {
    return 'Local exploration in $dest';
  }

  @override
  String recAlreadyThere(String dest) {
    return 'You are already in $dest — exploring the area locally, with no intercity transportation required.';
  }

  @override
  String recStopsIn(String places) {
    return 'Recommendations include stops in: $places';
  }

  @override
  String get recSelectedDuration => 'Selected Duration';

  @override
  String get recRecommendedDuration => 'Recommended Travel Duration';

  @override
  String get recRemainingDays => 'What About the Remaining Days?';

  @override
  String get recMoreDestinations => 'Additional Destination Suggestions';

  @override
  String get recDayByDay => 'Your Day-by-Day Plan';

  @override
  String get recDayByDayHint =>
      'A day-by-day breakdown of your journey and sightseeing.';

  @override
  String get recEditItinerary => 'Edit Itinerary';

  @override
  String get recNoRoutePlan => 'No route plan is currently available.';

  @override
  String get recWhyThisTrip => 'Why This Trip?';

  @override
  String get recPlacesToVisit => 'Places You Can Visit';

  @override
  String get recPlacesHint =>
      'Here are some places you can visit during your trip.';

  @override
  String get recNoAttractionData =>
      'No attraction data is currently available.';

  @override
  String get recDetailsUnavailable => 'Details unavailable';

  @override
  String get recPlanAnother => 'Plan Another Trip';

  @override
  String get recCostHint =>
      'Review the cost before submitting a booking request.';

  @override
  String get recAccommodation => 'Accommodation';

  @override
  String get recEstimateNote =>
      'This is an estimate, not a payment. Submitting a booking request does not charge you anything.';

  @override
  String get recBook => 'Book This Itinerary';

  @override
  String recDayN(int day) {
    return 'Day $day';
  }

  @override
  String get recMoveUp => 'Move up';

  @override
  String get recMoveDown => 'Move down';

  @override
  String get recEditText => 'Edit text / note';

  @override
  String get recAddActivity => 'Add Activity';

  @override
  String get recAddAttraction => 'Add Attraction';

  @override
  String get recEditingMode => 'Editing Mode';

  @override
  String get recEditingHint =>
      'Refine each day\'s schedule, add or remove activities, and edit any title or note. Travel legs stay as planned and cannot be changed here.';

  @override
  String get recSaveChanges => 'Save Changes';

  @override
  String get recReset => 'Reset to Recommended';

  @override
  String recTravelLeg(String from, String to) {
    return 'Travel · $from → $to';
  }

  @override
  String get recViewInMaps => 'View in Google Maps';

  @override
  String get recEditItem => 'Edit Itinerary Item';

  @override
  String get recItemTitle => 'Title';

  @override
  String get recItemNote => 'Note (optional)';

  @override
  String tripStartsIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Starts in $count days',
      one: 'Starts tomorrow',
    );
    return '$_temp0';
  }

  @override
  String tripDayOf(int day, int total, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left days left',
      one: '1 day left',
      zero: 'last day',
    );
    return 'Day $day of $total · $_temp0';
  }

  @override
  String get tripCompleted => 'Trip completed';

  @override
  String get hazardTitle => 'Travel alerts';

  @override
  String get hazardAvoid => 'avoid this area';

  @override
  String get hazardOpenMap => 'Open in map';

  @override
  String get hazardLandslide => 'Landslide';

  @override
  String get hazardFlood => 'Flood';

  @override
  String get hazardRoadBlock => 'Road blocked';

  @override
  String get hazardOther => 'Disaster';

  @override
  String get offlineMapsReady => 'Save a map for offline use';

  @override
  String get offlineMapsIntro =>
      'Do this on Wi-Fi before your trip. Google Maps keeps the area on your phone, so maps and directions work without internet in the mountains.';

  @override
  String get offlineMapsStep1 =>
      'Tap your destination below. Google Maps opens on that area.';

  @override
  String get offlineMapsStep2 =>
      'In Google Maps, tap your profile picture → Offline maps → Select your own map.';

  @override
  String get offlineMapsStep3 =>
      'Move the blue box to cover where you will travel, then tap Download.';

  @override
  String get offlineMapsStep4 =>
      'Saved maps expire after about a year; Google Maps updates them on Wi-Fi.';

  @override
  String get offlineMapsOpenFailed =>
      'Could not open Google Maps. Install or update it from the Play Store.';

  @override
  String get sosConfirmTitle => 'Send Emergency SOS?';

  @override
  String get sosConfirmBody =>
      'Your current location and emergency message will be prepared for your emergency contact.';

  @override
  String get sosSend => 'Send SOS';

  @override
  String get bookingCancelRequest => 'Cancel Booking Request';

  @override
  String get commonCall => 'Call';

  @override
  String get mapsOpenFailed => 'Unable to open Google Maps on this device.';

  @override
  String get mapsOfflineTitle => 'Map & Offline Access';

  @override
  String get mapsOfflineBody =>
      'Yatra uses Google Maps for navigation. If you may travel without internet, download the required area in Google Maps before your trip for offline use.';

  @override
  String get mapsOpen => 'Open Google Maps';

  @override
  String get transportBus => 'Bus';

  @override
  String get transportLocalBus => 'Local Bus';

  @override
  String get transportFlight => 'Flight';

  @override
  String get transportJeep => 'Jeep';

  @override
  String get transportMotorbike => 'Motorbike';

  @override
  String get transportPrivateVehicle => 'Private Vehicle';

  @override
  String get transportTrek => 'Trek';

  @override
  String get transportWalking => 'Walking';

  @override
  String get transportTaxi => 'Taxi';

  @override
  String get localWalkingDesc => 'Explore nearby attractions on foot';

  @override
  String get localWalkingDetails =>
      'Best for short distances and walking-friendly areas';

  @override
  String get localBusDesc => 'Use local public bus services';

  @override
  String get localBusDetails =>
      'Budget-friendly option for longer local journeys';

  @override
  String get localTaxiDesc => 'Travel between attractions by taxi';

  @override
  String get localTaxiDetails =>
      'Convenient and flexible for local sightseeing';

  @override
  String get localMotorbikeDesc => 'Explore locally by motorbike';

  @override
  String get localMotorbikeDetails => 'Suitable for experienced riders';

  @override
  String get localPrivateDesc => 'Travel in a private car or vehicle';

  @override
  String get localPrivateDetails =>
      'Comfortable option for families and groups';

  @override
  String routeLocalTransport(Object transport) {
    return 'Local Transportation: $transport';
  }

  @override
  String get routeNoTransport => 'No transportation selected';

  @override
  String routeExploreLocally(Object destination) {
    return 'Explore $destination Locally';
  }

  @override
  String get dayActivity => 'Activity';

  @override
  String get dayUnknownAttraction => 'Unknown attraction';

  @override
  String get dayRecommendedActivity => 'Recommended activity';

  @override
  String dayExploreExtra(Object place) {
    return 'Spend extra time exploring $place and its surroundings at your own pace';
  }

  @override
  String get dayEasyFamilyBreaks =>
      'Easy family-friendly exploration with frequent rest breaks';

  @override
  String get dayRestVeryYoung =>
      'Rest day and light acclimatization suitable for a very young child';

  @override
  String get dayEasySightseeing =>
      'Easy sightseeing and family-friendly exploration';

  @override
  String get dayRestChildren =>
      'Rest, easy exploration and acclimatization suitable for children';

  @override
  String get dayEverestAcclim =>
      'Acclimatization, rest and exploration of the Everest region';

  @override
  String get dayNamche =>
      'Acclimatization and exploration around Namche Bazaar';

  @override
  String get dayTrekPrep =>
      'Trekking preparation and exploration of the Everest region';

  @override
  String get dayRestReturn =>
      'Rest, acclimatization and preparation for the return journey';

  @override
  String get dayFinalEverest =>
      'Final Everest region exploration and trek preparation';

  @override
  String get dayEverestNext =>
      'Explore the Everest region and prepare for the next stage';

  @override
  String get dayRestFamilyBreaks =>
      'Rest, family-friendly activities and frequent breaks';

  @override
  String get dayEasyVeryYoung =>
      'Easy local exploration suitable for a very young child';

  @override
  String get dayEasyRegularRest =>
      'Easy sightseeing, family-friendly activities and regular rest breaks';

  @override
  String get dayRestGroup =>
      'Rest and easy local exploration suitable for the group';

  @override
  String get budgetVerdictLow => 'Budget Too Low';

  @override
  String get budgetVerdictOk => 'Budget Sufficient';

  @override
  String get budgetVerdictHigh => 'Budget More Than Enough';

  @override
  String budgetMsgLow(Object budget, Object total, Object shortfall) {
    return 'Your budget of $budget is not enough for this trip. The estimated total is $total. You are about $shortfall short. Consider increasing your budget or reducing optional expenses.';
  }

  @override
  String budgetMsgOk(Object budget, Object total) {
    return 'Your budget of $budget is suitable for this trip (estimated $total). You have enough for the journey and the recommended comfort level.';
  }

  @override
  String budgetMsgHigh(Object budget, Object total, Object spare) {
    return 'Your budget of $budget exceeds the estimated $total by about $spare. You have significant room for upgrades or extra activities.';
  }

  @override
  String budgetMinShortfall(Object budget, Object minimum, Object shortfall) {
    return 'Your budget is not enough for this trip.\nYour budget: $budget\nEstimated minimum: $minimum\nAdditional amount needed: $shortfall.\nIncrease your budget or adjust your trip.';
  }

  @override
  String get seasonMsgMustangMonsoon =>
      'Monsoon can bring rainfall, difficult road conditions and possible landslides. Travel may require extra planning.';

  @override
  String seasonMsgMustangGood(Object season) {
    return '$season is generally a favorable period for visiting Mustang.';
  }

  @override
  String get seasonMsgMustangWinter =>
      'Winter can bring colder temperatures and challenging conditions in higher areas. Check local conditions before travelling.';

  @override
  String get seasonMsgPokharaMonsoon =>
      'Rain may affect outdoor activities and visibility. Plan activities with weather conditions in mind.';

  @override
  String seasonMsgPokharaOk(Object season) {
    return '$season can be a good time to visit Pokhara. Check the weather before outdoor activities.';
  }

  @override
  String get seasonMsgChitwanMonsoon =>
      'Rain can affect outdoor activities and safari conditions.';

  @override
  String seasonMsgChitwanOk(Object season) {
    return '$season can be a suitable period for visiting Chitwan.';
  }

  @override
  String get seasonMsgTrekMonsoon =>
      'Rain, clouds and trail conditions can make trekking more challenging during monsoon.';

  @override
  String seasonMsgTrekGood(Object season) {
    return '$season is generally a favorable trekking period. Always check current trail and weather conditions.';
  }

  @override
  String seasonMsgTrekCold(Object season) {
    return '$season may bring colder conditions at higher elevations. Preparation and current weather information are important.';
  }

  @override
  String seasonMsgKathmandu(Object season) {
    return '$season can be a suitable time to explore Kathmandu. Check the weather when planning outdoor activities.';
  }

  @override
  String recDaysRange(Object minimum, Object maximum) {
    return '$minimum-$maximum days';
  }

  @override
  String recTripTitle(Object time) {
    return 'Recommended $time Trip';
  }

  @override
  String recDurationFor(Object destination, Object time) {
    return 'For $destination, we recommend $time.';
  }

  @override
  String get recDurationTooShortTitle => 'Trip Duration Is Too Short';

  @override
  String get recDurationExtraTitle => 'You Have Extra Days';

  @override
  String get recDurationTitle => 'Recommended Duration';

  @override
  String recDurationShort(Object selected, Object minimum, Object shortage) {
    return 'You have $selected day(s), but the recommended trip needs at least $minimum days. You need approximately $shortage more day(s).';
  }

  @override
  String recDurationLong(Object selected, Object minimum, Object extra) {
    return 'You have $selected day(s). The actual journey uses about $minimum day(s), leaving $extra extra day(s) available for other destinations.';
  }

  @override
  String recDurationFits(Object selected) {
    return 'Your selected $selected-day duration fits the recommended travel duration.';
  }

  @override
  String recRemainingNone(Object destination) {
    return 'Your selected duration is already close to the recommended time for $destination.';
  }

  @override
  String recRemaining(
    Object destination,
    Object minimum,
    Object remaining,
    Object selected,
  ) {
    return 'The $destination journey uses about $minimum day(s). You have $remaining remaining day(s) from your $selected-day trip. These days are not added to the $destination itinerary. You can use them to explore other destinations in Nepal.';
  }

  @override
  String get recScoreExcellent => 'Excellent';

  @override
  String get recScoreVeryGood => 'Very Good';

  @override
  String get recScoreGood => 'Good';

  @override
  String get recScoreModerate => 'Moderate';

  @override
  String get recScoreCaution => 'Needs Caution';

  @override
  String get recFactorIntl =>
      'The recommendation considers that international travellers may need additional attention to local transportation, acclimatization and travel conditions in Nepal.';

  @override
  String get recFactorDomestic =>
      'The recommendation considers that domestic travellers are travelling within Nepal and may already be familiar with local travel conditions.';

  @override
  String get recFactorSeason =>
      'Travel suitability is based on the selected season and destination.';

  @override
  String get recFactorRoute =>
      'The selected route and transportation are included in the trip calculation.';

  @override
  String recFactorGroup(Object adults, Object children) {
    return 'The travelling group contains $adults adult(s) and $children child(ren).';
  }

  @override
  String get recFactorVeryYoung =>
      'The itinerary is adjusted for a very young child by prioritizing easier activities, shorter sightseeing periods and additional rest.';

  @override
  String get recFactorChild =>
      'The itinerary considers the child age by prioritizing family-friendly activities, moderate sightseeing and regular rest.';

  @override
  String get recFactorOlderChild =>
      'The itinerary considers the child age and allows a wider range of moderate sightseeing activities.';

  @override
  String get recFactorTeen =>
      'The itinerary considers the teenager age and allows greater flexibility for activities and sightseeing.';

  @override
  String recFactorChildAges(Object ages) {
    return 'The individual child ages considered by the recommendation are: $ages.';
  }

  @override
  String get recFactorAdults =>
      'All travellers are adults, so the itinerary can use a more flexible sightseeing schedule.';

  @override
  String get recFactorSenior =>
      'The itinerary considers senior travellers by allowing easier activities and rest periods.';

  @override
  String get recFactorGroupSupport =>
      'Travelling as a group can provide additional support during the journey.';

  @override
  String get recFactorSolo =>
      'Solo travel requires additional attention to transportation and safety.';

  @override
  String get recFactorMustang =>
      'Mustang travel should account for changing mountain weather and road conditions.';

  @override
  String get recFactorFamily =>
      'Family travel benefits from allowing additional rest and flexible activities.';

  @override
  String get recFactorMonsoonMustang =>
      'Monsoon conditions may affect Mustang road travel and accessibility.';

  @override
  String get recReasonIntl =>
      'The recommendation considers the needs of international travellers visiting Nepal, including local travel conditions and acclimatization.';

  @override
  String get recReasonDomestic =>
      'The recommendation considers that domestic travellers are travelling within Nepal and may have greater familiarity with local travel conditions.';

  @override
  String recReasonGroup(Object adults, Object children) {
    return 'The trip is planned for $adults adult(s) and $children child(ren).';
  }

  @override
  String recReasonVeryYoung(Object age) {
    return 'The youngest child is $age years old, so the itinerary prioritizes easy activities, shorter sightseeing periods and additional rest.';
  }

  @override
  String recReasonYoung(Object age) {
    return 'The youngest child is $age years old, so the itinerary prioritizes family-friendly activities and regular rest.';
  }

  @override
  String recReasonOlder(Object age) {
    return 'The youngest child is $age years old, allowing a wider range of moderate sightseeing activities.';
  }

  @override
  String recReasonTeen(Object age) {
    return 'The youngest traveller under 18 is $age years old, so the itinerary allows greater flexibility for activities.';
  }

  @override
  String recReasonChildAges(Object ages) {
    return 'Individual child ages considered: $ages.';
  }

  @override
  String get recReasonRoute =>
      'The recommended duration is calculated from your actual travel route.';

  @override
  String get recReasonSeparate =>
      'Transportation time and destination exploration time are calculated separately.';

  @override
  String get recReasonRoundTrip =>
      'Your round-trip selection includes both the outbound and return journeys.';

  @override
  String get recReasonOneWay =>
      'Your one-way selection calculates the journey to the destination without adding a return journey.';

  @override
  String get recReasonMustang =>
      'Mustang requires additional time to explore attractions such as Jomsom, Kagbeni and Marpha.';

  @override
  String get recReasonEverest =>
      'Everest trips require additional time for trekking and acclimatization.';

  @override
  String get recReasonFamily =>
      'Family travel is considered with a more comfortable and flexible itinerary.';

  @override
  String get recReasonNotExpanded =>
      'The recommendation is not expanded just because the traveller has more available days.';
}
