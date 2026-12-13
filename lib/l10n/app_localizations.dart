import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ne.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ne'),
  ];

  /// No description provided for @homePlanTrip.
  ///
  /// In en, this message translates to:
  /// **'Plan Trip'**
  String get homePlanTrip;

  /// No description provided for @homeMyBookings.
  ///
  /// In en, this message translates to:
  /// **'My Bookings'**
  String get homeMyBookings;

  /// No description provided for @homeSos.
  ///
  /// In en, this message translates to:
  /// **'SOS'**
  String get homeSos;

  /// No description provided for @homeOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get homeOffline;

  /// No description provided for @bookingsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Bookings'**
  String get bookingsTitle;

  /// No description provided for @bookingsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No bookings yet'**
  String get bookingsEmptyTitle;

  /// No description provided for @bookingsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Your booked itineraries will appear here.'**
  String get bookingsEmptyHint;

  /// No description provided for @bookingsPlanTripCta.
  ///
  /// In en, this message translates to:
  /// **'Plan a Trip'**
  String get bookingsPlanTripCta;

  /// No description provided for @bookingsDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Booking Details'**
  String get bookingsDetailsTitle;

  /// No description provided for @bookingsCoordinator.
  ///
  /// In en, this message translates to:
  /// **'Travel Coordinator'**
  String get bookingsCoordinator;

  /// No description provided for @bookingsCoordinatorNotAssigned.
  ///
  /// In en, this message translates to:
  /// **'Not assigned yet.'**
  String get bookingsCoordinatorNotAssigned;

  /// No description provided for @bookingsCoordinatorPending.
  ///
  /// In en, this message translates to:
  /// **'Contact information will appear after your booking is reviewed.'**
  String get bookingsCoordinatorPending;

  /// No description provided for @adminTitle.
  ///
  /// In en, this message translates to:
  /// **'Admin Frontend'**
  String get adminTitle;

  /// No description provided for @adminDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get adminDashboard;

  /// No description provided for @adminBookings.
  ///
  /// In en, this message translates to:
  /// **'Booking Requests'**
  String get adminBookings;

  /// No description provided for @sosTitle.
  ///
  /// In en, this message translates to:
  /// **'Emergency Assistance'**
  String get sosTitle;

  /// No description provided for @offlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline Access'**
  String get offlineTitle;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileLogout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get profileLogout;

  /// No description provided for @authEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get authEmailRequired;

  /// No description provided for @authEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get authEmailInvalid;

  /// No description provided for @authPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get authPasswordRequired;

  /// No description provided for @authPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get authPasswordTooShort;

  /// No description provided for @authEmailAddressInvalid.
  ///
  /// In en, this message translates to:
  /// **'The email address is invalid.'**
  String get authEmailAddressInvalid;

  /// No description provided for @authEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @loginProfileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Login successful, but your profile could not be loaded.'**
  String get loginProfileLoadFailed;

  /// No description provided for @loginInvalidCredential.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get loginInvalidCredential;

  /// No description provided for @loginUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'No account found with this email.'**
  String get loginUserNotFound;

  /// No description provided for @loginWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password.'**
  String get loginWrongPassword;

  /// No description provided for @loginUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled.'**
  String get loginUserDisabled;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to log in.'**
  String get loginFailed;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue planning your journey.'**
  String get loginSubtitle;

  /// No description provided for @loginPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginPasswordHint;

  /// No description provided for @loginForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get loginForgotPassword;

  /// No description provided for @loginSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Logging in...'**
  String get loginSubmitting;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginButton;

  /// No description provided for @loginNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get loginNoAccount;

  /// No description provided for @loginSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get loginSignUp;

  /// No description provided for @loginResetNeedsEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your account email above, then tap again.'**
  String get loginResetNeedsEmail;

  /// No description provided for @loginResetSent.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for {email}, a reset link is on its way.'**
  String loginResetSent(String email);

  /// No description provided for @loginResetFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the reset email. Please try again.'**
  String get loginResetFailed;

  /// No description provided for @signupNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Full name is required'**
  String get signupNameRequired;

  /// No description provided for @signupNameTooShort.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get signupNameTooShort;

  /// No description provided for @signupConfirmRequired.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get signupConfirmRequired;

  /// No description provided for @signupPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get signupPasswordMismatch;

  /// No description provided for @signupVerificationSent.
  ///
  /// In en, this message translates to:
  /// **'Account created. We sent a verification link to {email}. Please log in.'**
  String signupVerificationSent(String email);

  /// No description provided for @signupCreated.
  ///
  /// In en, this message translates to:
  /// **'Account created. Please log in.'**
  String get signupCreated;

  /// No description provided for @signupEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'An account already exists with this email.'**
  String get signupEmailInUse;

  /// No description provided for @signupWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is too weak.'**
  String get signupWeakPassword;

  /// No description provided for @signupNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'Email/password sign-up is not enabled in Firebase.'**
  String get signupNotEnabled;

  /// No description provided for @commonNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Network error. Please check your internet connection.'**
  String get commonNetworkError;

  /// No description provided for @signupFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to create account.'**
  String get signupFailed;

  /// No description provided for @signupFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Unable to create account. Please try again.'**
  String get signupFailedRetry;

  /// No description provided for @signupTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get signupTitle;

  /// No description provided for @signupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join Yatra and start planning your journey.'**
  String get signupSubtitle;

  /// No description provided for @signupFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get signupFullName;

  /// No description provided for @signupFullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your full name'**
  String get signupFullNameHint;

  /// No description provided for @signupPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters'**
  String get signupPasswordHint;

  /// No description provided for @signupConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get signupConfirmPassword;

  /// No description provided for @signupConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get signupConfirmHint;

  /// No description provided for @signupSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Creating Account...'**
  String get signupSubmitting;

  /// No description provided for @signupButton.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get signupButton;

  /// No description provided for @signupHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get signupHaveAccount;

  /// No description provided for @signupLogIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get signupLogIn;

  /// No description provided for @touristSetupSelectPrompt.
  ///
  /// In en, this message translates to:
  /// **'Please select your tourist type.'**
  String get touristSetupSelectPrompt;

  /// No description provided for @touristSetupSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save tourist type: {error}'**
  String touristSetupSaveFailed(String error);

  /// No description provided for @touristSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'About You'**
  String get touristSetupTitle;

  /// No description provided for @touristTypeQuestion.
  ///
  /// In en, this message translates to:
  /// **'What type of tourist are you?'**
  String get touristTypeQuestion;

  /// No description provided for @touristTypeHelp.
  ///
  /// In en, this message translates to:
  /// **'This helps Yatra personalize your travel experience.'**
  String get touristTypeHelp;

  /// No description provided for @touristTypeDomestic.
  ///
  /// In en, this message translates to:
  /// **'Domestic Tourist'**
  String get touristTypeDomestic;

  /// No description provided for @touristTypeDomesticHint.
  ///
  /// In en, this message translates to:
  /// **'I am travelling within Nepal.'**
  String get touristTypeDomesticHint;

  /// No description provided for @touristTypeInternational.
  ///
  /// In en, this message translates to:
  /// **'International Tourist'**
  String get touristTypeInternational;

  /// No description provided for @touristTypeInternationalHint.
  ///
  /// In en, this message translates to:
  /// **'I am visiting Nepal from another country.'**
  String get touristTypeInternationalHint;

  /// No description provided for @commonContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover Nepal, One Journey at a Time.'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your journey through Nepal starts here.'**
  String get welcomeSubtitle;

  /// No description provided for @commonStartPlanning.
  ///
  /// In en, this message translates to:
  /// **'Start Planning'**
  String get commonStartPlanning;

  /// No description provided for @welcomeLogIn.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Log in'**
  String get welcomeLogIn;

  /// No description provided for @commonPlanYourTrip.
  ///
  /// In en, this message translates to:
  /// **'Plan Your Trip'**
  String get commonPlanYourTrip;

  /// No description provided for @planTripTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s plan your journey'**
  String get planTripTitle;

  /// No description provided for @planTripSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll help you create a personalized travel plan for Nepal.'**
  String get planTripSubtitle;

  /// No description provided for @planTripCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Personalized Travel Planning'**
  String get planTripCardTitle;

  /// No description provided for @planTripCardBody.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your journey, preferences, budget and travel style. Yatra will then recommend a suitable destination and travel plan.'**
  String get planTripCardBody;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Explore Nepal. Plan Your Journey.'**
  String get splashTagline;

  /// No description provided for @homeProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get homeProfile;

  /// No description provided for @homeExploreDestinations.
  ///
  /// In en, this message translates to:
  /// **'Explore Destinations'**
  String get homeExploreDestinations;

  /// No description provided for @homeExploreHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a destination to discover its packages'**
  String get homeExploreHint;

  /// No description provided for @homeNoDestinations.
  ///
  /// In en, this message translates to:
  /// **'No destinations are available right now.'**
  String get homeNoDestinations;

  /// No description provided for @homePopularPackages.
  ///
  /// In en, this message translates to:
  /// **'Popular Packages'**
  String get homePopularPackages;

  /// No description provided for @homePopularHint.
  ///
  /// In en, this message translates to:
  /// **'Handpicked journeys across Nepal'**
  String get homePopularHint;

  /// No description provided for @homeNoPackages.
  ///
  /// In en, this message translates to:
  /// **'No packages in this region yet.'**
  String get homeNoPackages;

  /// No description provided for @homeTryAnother.
  ///
  /// In en, this message translates to:
  /// **'Try another destination.'**
  String get homeTryAnother;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @homeHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Explore Nepal.\nPlan Your Journey.'**
  String get homeHeroTitle;

  /// No description provided for @homeHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From the Everest trails to the jungles of Chitwan — build your perfect trip.'**
  String get homeHeroSubtitle;

  /// No description provided for @homePlanOwnTrip.
  ///
  /// In en, this message translates to:
  /// **'Plan your own trip'**
  String get homePlanOwnTrip;

  /// No description provided for @homePlanOwnTripHint.
  ///
  /// In en, this message translates to:
  /// **'Get a personalized plan for your journey'**
  String get homePlanOwnTripHint;

  /// No description provided for @homePackageCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 package} other{{count} packages}}'**
  String homePackageCount(int count);

  /// No description provided for @commonDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String commonDays(int count);

  /// No description provided for @homeAllRegions.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get homeAllRegions;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ne'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ne':
      return AppLocalizationsNe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
