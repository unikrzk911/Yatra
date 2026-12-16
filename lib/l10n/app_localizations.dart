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

  /// No description provided for @commonName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get commonName;

  /// No description provided for @commonPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get commonPhone;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get commonNotSet;

  /// No description provided for @profileLogOut.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get profileLogOut;

  /// No description provided for @commonEmergencyContact.
  ///
  /// In en, this message translates to:
  /// **'Emergency Contact'**
  String get commonEmergencyContact;

  /// No description provided for @profileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your profile.'**
  String get profileLoadFailed;

  /// No description provided for @profileEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get profileEdit;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated.'**
  String get profileUpdated;

  /// No description provided for @profileUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to update profile. Please try again.'**
  String get profileUpdateFailed;

  /// No description provided for @profileContactUpdated.
  ///
  /// In en, this message translates to:
  /// **'Emergency contact updated.'**
  String get profileContactUpdated;

  /// No description provided for @profileContactUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to update emergency contact. Please try again.'**
  String get profileContactUpdateFailed;

  /// No description provided for @profileLanguageSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to save language preference.'**
  String get profileLanguageSaveFailed;

  /// No description provided for @profileLogOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get profileLogOutTitle;

  /// No description provided for @profileLogOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get profileLogOutConfirm;

  /// No description provided for @profilePersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal Info'**
  String get profilePersonalInfo;

  /// No description provided for @profilePersonalInfoHint.
  ///
  /// In en, this message translates to:
  /// **'Your account information is saved to your Yatra profile.'**
  String get profilePersonalInfoHint;

  /// No description provided for @profileTravelPreferences.
  ///
  /// In en, this message translates to:
  /// **'Travel Preferences'**
  String get profileTravelPreferences;

  /// No description provided for @commonTouristType.
  ///
  /// In en, this message translates to:
  /// **'Tourist Type'**
  String get commonTouristType;

  /// No description provided for @profileNotSetYet.
  ///
  /// In en, this message translates to:
  /// **'Not set yet'**
  String get profileNotSetYet;

  /// No description provided for @profileNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get profileNote;

  /// No description provided for @profileTouristTypeNote.
  ///
  /// In en, this message translates to:
  /// **'Your default tourist type is used to personalize pricing. Each planned trip keeps its own tourist type.'**
  String get profileTouristTypeNote;

  /// No description provided for @profileContactHint.
  ///
  /// In en, this message translates to:
  /// **'Included in your SOS share message.'**
  String get profileContactHint;

  /// No description provided for @profileNoContact.
  ///
  /// In en, this message translates to:
  /// **'No emergency contact saved. Add one so SOS can include it.'**
  String get profileNoContact;

  /// No description provided for @profileEditContact.
  ///
  /// In en, this message translates to:
  /// **'Edit Emergency Contact'**
  String get profileEditContact;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguage;

  /// No description provided for @profileLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'Choose the app language. Some trip details are still shown in English.'**
  String get profileLanguageHint;

  /// No description provided for @profileYourStuff.
  ///
  /// In en, this message translates to:
  /// **'Your Stuff'**
  String get profileYourStuff;

  /// No description provided for @profileAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get profileAdmin;

  /// No description provided for @profileAdminHint.
  ///
  /// In en, this message translates to:
  /// **'Role-protected admin dashboard'**
  String get profileAdminHint;

  /// No description provided for @profileAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profileAccount;

  /// No description provided for @profileSignOutHint.
  ///
  /// In en, this message translates to:
  /// **'Sign out of Yatra on this device.'**
  String get profileSignOutHint;

  /// No description provided for @profileDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Yatra traveler'**
  String get profileDefaultName;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @sosPolice.
  ///
  /// In en, this message translates to:
  /// **'Police'**
  String get sosPolice;

  /// No description provided for @sosFire.
  ///
  /// In en, this message translates to:
  /// **'Fire'**
  String get sosFire;

  /// No description provided for @sosAmbulance.
  ///
  /// In en, this message translates to:
  /// **'Ambulance'**
  String get sosAmbulance;

  /// No description provided for @sosTouristPolice.
  ///
  /// In en, this message translates to:
  /// **'Tourist Police'**
  String get sosTouristPolice;

  /// No description provided for @sosProfileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Saved profile information could not be loaded. You can still share your current location.'**
  String get sosProfileLoadFailed;

  /// No description provided for @sosLocationFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read your location. Check location permissions and try again.'**
  String get sosLocationFailed;

  /// No description provided for @sosIntro.
  ///
  /// In en, this message translates to:
  /// **'SOS never sends anything automatically. You review and share your location + emergency contact message below.'**
  String get sosIntro;

  /// No description provided for @sosEmergencyNumbers.
  ///
  /// In en, this message translates to:
  /// **'Emergency Numbers'**
  String get sosEmergencyNumbers;

  /// No description provided for @sosCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current Location'**
  String get sosCurrentLocation;

  /// No description provided for @sosLocationNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Location access is not allowed. Allow location permission for Yatra so SOS can pin where you are.'**
  String get sosLocationNotAllowed;

  /// No description provided for @sosOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Location Settings'**
  String get sosOpenSettings;

  /// No description provided for @sosShare.
  ///
  /// In en, this message translates to:
  /// **'Share SOS Message'**
  String get sosShare;

  /// No description provided for @sosOpenMaps.
  ///
  /// In en, this message translates to:
  /// **'Open My Location in Google Maps'**
  String get sosOpenMaps;

  /// No description provided for @sosLoadingContact.
  ///
  /// In en, this message translates to:
  /// **'Loading emergency contact…'**
  String get sosLoadingContact;

  /// No description provided for @sosContactInProfile.
  ///
  /// In en, this message translates to:
  /// **'You can add or update an emergency contact in Profile.'**
  String get sosContactInProfile;

  /// No description provided for @sosNoContact.
  ///
  /// In en, this message translates to:
  /// **'No emergency contact saved yet.'**
  String get sosNoContact;

  /// No description provided for @sosNoContactHint.
  ///
  /// In en, this message translates to:
  /// **'Add one in Profile so it is included in your SOS share message.'**
  String get sosNoContactHint;

  /// No description provided for @sosCall.
  ///
  /// In en, this message translates to:
  /// **'Call {name}'**
  String sosCall(String name);

  /// No description provided for @sosLocating.
  ///
  /// In en, this message translates to:
  /// **'Locating you…'**
  String get sosLocating;

  /// No description provided for @sosNoLocationAccess.
  ///
  /// In en, this message translates to:
  /// **'No location access.'**
  String get sosNoLocationAccess;

  /// No description provided for @sosLocationApprox.
  ///
  /// In en, this message translates to:
  /// **'Could not pin your exact location. Share message will note this and still work.'**
  String get sosLocationApprox;

  /// No description provided for @sosLocated.
  ///
  /// In en, this message translates to:
  /// **'Located. Your SOS message includes a Google Maps pin.'**
  String get sosLocated;

  /// No description provided for @sosDialFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the dialer. Dial {number}.'**
  String sosDialFailed(String number);

  /// No description provided for @offlineIntro.
  ///
  /// In en, this message translates to:
  /// **'Your trips keep working without internet. Open Yatra once on a connection after booking, and your bookings, itineraries and trip progress are saved on this phone.'**
  String get offlineIntro;

  /// No description provided for @offlineComing.
  ///
  /// In en, this message translates to:
  /// **'Coming with Offline Sync'**
  String get offlineComing;

  /// No description provided for @offlineMaps.
  ///
  /// In en, this message translates to:
  /// **'Offline Google Maps'**
  String get offlineMaps;

  /// No description provided for @offlineMapsHint.
  ///
  /// In en, this message translates to:
  /// **'Download the Google Maps area for your destination so it works without a connection during an emergency or in remote areas.'**
  String get offlineMapsHint;

  /// No description provided for @offlineComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get offlineComingSoon;

  /// No description provided for @offlineSos.
  ///
  /// In en, this message translates to:
  /// **'Offline SOS Data'**
  String get offlineSos;

  /// No description provided for @offlineSosHint.
  ///
  /// In en, this message translates to:
  /// **'Keep the last-known location and emergency contact cached so SOS guidance is available without a connection.'**
  String get offlineSosHint;

  /// No description provided for @offlineWorksToday.
  ///
  /// In en, this message translates to:
  /// **'What works today'**
  String get offlineWorksToday;

  /// No description provided for @offlineWorksMaps.
  ///
  /// In en, this message translates to:
  /// **'Google Maps links open for legs you tap.'**
  String get offlineWorksMaps;

  /// No description provided for @offlineWorksView.
  ///
  /// In en, this message translates to:
  /// **'View in Google Maps from both itinerary review and booking details.'**
  String get offlineWorksView;

  /// No description provided for @offlineWorksRoute.
  ///
  /// In en, this message translates to:
  /// **'Route is generated offline, no connection needed.'**
  String get offlineWorksRoute;

  /// No description provided for @offlineWorksTrips.
  ///
  /// In en, this message translates to:
  /// **'My Bookings, day-by-day itineraries and the trip progress bar open offline. Status changes sync when you reconnect.'**
  String get offlineWorksTrips;

  /// No description provided for @commonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get commonTryAgain;

  /// No description provided for @bookingsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your bookings. Please try again.'**
  String get bookingsLoadFailed;

  /// No description provided for @bookingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 booking} other{{count} bookings}}'**
  String bookingsCount(int count);

  /// No description provided for @commonTravelers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 traveler} other{{count} travelers}}'**
  String commonTravelers(int count);

  /// No description provided for @bookingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This booking is no longer available.'**
  String get bookingUnavailable;

  /// No description provided for @bookingLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load this booking. Please try again.'**
  String get bookingLoadFailed;

  /// No description provided for @bookingCancelFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel this booking request. Please try again.'**
  String get bookingCancelFailed;

  /// No description provided for @commonActionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not open this action on the device.'**
  String get commonActionUnavailable;

  /// No description provided for @bookingCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel Booking Request?'**
  String get bookingCancelTitle;

  /// No description provided for @bookingCancelBody.
  ///
  /// In en, this message translates to:
  /// **'Your pending booking request will be cancelled. The booking will remain in your booking history.'**
  String get bookingCancelBody;

  /// No description provided for @bookingKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep Booking'**
  String get bookingKeep;

  /// No description provided for @bookingCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel Booking'**
  String get bookingCancel;

  /// No description provided for @bookingCancelled.
  ///
  /// In en, this message translates to:
  /// **'Booking request cancelled.'**
  String get bookingCancelled;

  /// No description provided for @bookingReference.
  ///
  /// In en, this message translates to:
  /// **'Booking Reference: {code}'**
  String bookingReference(String code);

  /// No description provided for @bookingTripSummary.
  ///
  /// In en, this message translates to:
  /// **'Trip Summary'**
  String get bookingTripSummary;

  /// No description provided for @commonDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get commonDestination;

  /// No description provided for @commonPackage.
  ///
  /// In en, this message translates to:
  /// **'Package'**
  String get commonPackage;

  /// No description provided for @commonTripDates.
  ///
  /// In en, this message translates to:
  /// **'Trip Dates'**
  String get commonTripDates;

  /// No description provided for @commonTripType.
  ///
  /// In en, this message translates to:
  /// **'Trip Type'**
  String get commonTripType;

  /// No description provided for @commonDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get commonDuration;

  /// No description provided for @commonTravelType.
  ///
  /// In en, this message translates to:
  /// **'Travel Type'**
  String get commonTravelType;

  /// No description provided for @commonTravelersLabel.
  ///
  /// In en, this message translates to:
  /// **'Travelers'**
  String get commonTravelersLabel;

  /// No description provided for @commonAdults.
  ///
  /// In en, this message translates to:
  /// **'Adults'**
  String get commonAdults;

  /// No description provided for @commonChildren.
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get commonChildren;

  /// No description provided for @commonEstimatedCost.
  ///
  /// In en, this message translates to:
  /// **'Estimated Trip Cost'**
  String get commonEstimatedCost;

  /// No description provided for @commonTripRoute.
  ///
  /// In en, this message translates to:
  /// **'Trip Route'**
  String get commonTripRoute;

  /// No description provided for @commonGoing.
  ///
  /// In en, this message translates to:
  /// **'Going'**
  String get commonGoing;

  /// No description provided for @commonComingBack.
  ///
  /// In en, this message translates to:
  /// **'Coming Back'**
  String get commonComingBack;

  /// No description provided for @commonItinerary.
  ///
  /// In en, this message translates to:
  /// **'Itinerary'**
  String get commonItinerary;

  /// No description provided for @bookingDaySummary.
  ///
  /// In en, this message translates to:
  /// **'Day {day} — {items}'**
  String bookingDaySummary(int day, String items);

  /// No description provided for @commonLocalExplorationNote.
  ///
  /// In en, this message translates to:
  /// **'Local exploration: use the transportation you selected in the Route Builder.'**
  String get commonLocalExplorationNote;

  /// No description provided for @bookingStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get bookingStatusPending;

  /// No description provided for @bookingStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get bookingStatusConfirmed;

  /// No description provided for @bookingStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get bookingStatusCancelled;

  /// No description provided for @bookingStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get bookingStatusCompleted;

  /// No description provided for @reviewSubmitFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not submit your booking request. Please check your connection and try again.'**
  String get reviewSubmitFailed;

  /// No description provided for @reviewSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Booking request submitted.'**
  String get reviewSubmitted;

  /// No description provided for @reviewSubmittedBody.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}\n\nA travel coordinator will be assigned after the booking is reviewed.'**
  String reviewSubmittedBody(String status);

  /// No description provided for @reviewViewBooking.
  ///
  /// In en, this message translates to:
  /// **'View Booking'**
  String get reviewViewBooking;

  /// No description provided for @reviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review Your Trip'**
  String get reviewTitle;

  /// No description provided for @reviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm the details below before submitting your trip booking request.'**
  String get reviewSubtitle;

  /// No description provided for @reviewTravelerCount.
  ///
  /// In en, this message translates to:
  /// **'Traveler Count'**
  String get reviewTravelerCount;

  /// No description provided for @reviewEstimateNote.
  ///
  /// In en, this message translates to:
  /// **'This is an estimate based on the trip you planned. No payment is taken when you submit a booking request.'**
  String get reviewEstimateNote;

  /// No description provided for @commonTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get commonTransport;

  /// No description provided for @commonStay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get commonStay;

  /// No description provided for @commonActivities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get commonActivities;

  /// No description provided for @reviewSelectedItinerary.
  ///
  /// In en, this message translates to:
  /// **'Selected Itinerary'**
  String get reviewSelectedItinerary;

  /// No description provided for @reviewSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit Booking Request'**
  String get reviewSubmit;

  /// No description provided for @commonRestDay.
  ///
  /// In en, this message translates to:
  /// **'Rest / free time'**
  String get commonRestDay;

  /// No description provided for @datesSelect.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get datesSelect;

  /// No description provided for @datesTouristTypeMissing.
  ///
  /// In en, this message translates to:
  /// **'Your tourist type is not set. Please log in again to complete your account setup.'**
  String get datesTouristTypeMissing;

  /// No description provided for @datesProfileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your profile. Please try again.'**
  String get datesProfileLoadFailed;

  /// No description provided for @datesTitle.
  ///
  /// In en, this message translates to:
  /// **'Travel Dates'**
  String get datesTitle;

  /// No description provided for @datesQuestion.
  ///
  /// In en, this message translates to:
  /// **'When are you travelling?'**
  String get datesQuestion;

  /// No description provided for @datesHint.
  ///
  /// In en, this message translates to:
  /// **'Select your departure and return dates.'**
  String get datesHint;

  /// No description provided for @datesDepartureDate.
  ///
  /// In en, this message translates to:
  /// **'Departure Date'**
  String get datesDepartureDate;

  /// No description provided for @datesDeparture.
  ///
  /// In en, this message translates to:
  /// **'Departure'**
  String get datesDeparture;

  /// No description provided for @datesReturnDate.
  ///
  /// In en, this message translates to:
  /// **'Return Date'**
  String get datesReturnDate;

  /// No description provided for @datesReturn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get datesReturn;

  /// No description provided for @datesTripDuration.
  ///
  /// In en, this message translates to:
  /// **'Trip Duration: {count, plural, =1{1 day} other{{count} days}}'**
  String datesTripDuration(int count);

  /// No description provided for @datesSelectReturn.
  ///
  /// In en, this message translates to:
  /// **'Now select your return date.'**
  String get datesSelectReturn;

  /// No description provided for @groupTitle.
  ///
  /// In en, this message translates to:
  /// **'Travel Group'**
  String get groupTitle;

  /// No description provided for @groupQuestion.
  ///
  /// In en, this message translates to:
  /// **'How are you travelling?'**
  String get groupQuestion;

  /// No description provided for @groupHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us who you are travelling with.'**
  String get groupHint;

  /// No description provided for @travelTypeSolo.
  ///
  /// In en, this message translates to:
  /// **'Solo'**
  String get travelTypeSolo;

  /// No description provided for @groupSoloHint.
  ///
  /// In en, this message translates to:
  /// **'I am travelling alone'**
  String get groupSoloHint;

  /// No description provided for @travelTypeGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get travelTypeGroup;

  /// No description provided for @groupGroupHint.
  ///
  /// In en, this message translates to:
  /// **'I am travelling with others'**
  String get groupGroupHint;

  /// No description provided for @groupWho.
  ///
  /// In en, this message translates to:
  /// **'Who is travelling?'**
  String get groupWho;

  /// No description provided for @groupAdultsHint.
  ///
  /// In en, this message translates to:
  /// **'18 years and above'**
  String get groupAdultsHint;

  /// No description provided for @groupChildrenHint.
  ///
  /// In en, this message translates to:
  /// **'Under 18 years'**
  String get groupChildrenHint;

  /// No description provided for @ageUnder18.
  ///
  /// In en, this message translates to:
  /// **'Under 18'**
  String get ageUnder18;

  /// No description provided for @ageTitle.
  ///
  /// In en, this message translates to:
  /// **'Traveller Ages'**
  String get ageTitle;

  /// No description provided for @ageQuestionSolo.
  ///
  /// In en, this message translates to:
  /// **'How old are you?'**
  String get ageQuestionSolo;

  /// No description provided for @ageQuestionGroup.
  ///
  /// In en, this message translates to:
  /// **'How old are the travellers?'**
  String get ageQuestionGroup;

  /// No description provided for @ageHintSolo.
  ///
  /// In en, this message translates to:
  /// **'Your age helps Yatra suggest a suitable travel pace and experience.'**
  String get ageHintSolo;

  /// No description provided for @ageHintGroup.
  ///
  /// In en, this message translates to:
  /// **'The ages of all travellers help Yatra calculate a suitable travel pace and duration for the whole group.'**
  String get ageHintGroup;

  /// No description provided for @ageYourAge.
  ///
  /// In en, this message translates to:
  /// **'Your Age'**
  String get ageYourAge;

  /// No description provided for @ageAdultN.
  ///
  /// In en, this message translates to:
  /// **'Adult {n}'**
  String ageAdultN(int n);

  /// No description provided for @ageChildN.
  ///
  /// In en, this message translates to:
  /// **'Child {n}'**
  String ageChildN(int n);

  /// No description provided for @ageEnterAdult.
  ///
  /// In en, this message translates to:
  /// **'Enter adult age'**
  String get ageEnterAdult;

  /// No description provided for @ageEnterChild.
  ///
  /// In en, this message translates to:
  /// **'Enter child age'**
  String get ageEnterChild;

  /// No description provided for @ageAdultInvalid.
  ///
  /// In en, this message translates to:
  /// **'Adults must be 18 or older'**
  String get ageAdultInvalid;

  /// No description provided for @ageChildInvalid.
  ///
  /// In en, this message translates to:
  /// **'Children must be aged 1–17'**
  String get ageChildInvalid;

  /// No description provided for @ageGroup.
  ///
  /// In en, this message translates to:
  /// **'Age group: {group}'**
  String ageGroup(String group);

  /// No description provided for @touristTypeAsQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who are you travelling as?'**
  String get touristTypeAsQuestion;

  /// No description provided for @touristTypeAsHint.
  ///
  /// In en, this message translates to:
  /// **'Choose the option that best describes your trip.'**
  String get touristTypeAsHint;

  /// No description provided for @touristTypeDomesticLong.
  ///
  /// In en, this message translates to:
  /// **'I am travelling within Nepal as a domestic tourist.'**
  String get touristTypeDomesticLong;

  /// No description provided for @budgetNotProvided.
  ///
  /// In en, this message translates to:
  /// **'Not provided'**
  String get budgetNotProvided;

  /// No description provided for @budgetYears.
  ///
  /// In en, this message translates to:
  /// **'{age} years'**
  String budgetYears(int age);

  /// No description provided for @budgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Travel Budget'**
  String get budgetTitle;

  /// No description provided for @budgetQuestion.
  ///
  /// In en, this message translates to:
  /// **'What is your travel budget?'**
  String get budgetQuestion;

  /// No description provided for @budgetHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the total amount you are comfortable spending on this trip.'**
  String get budgetHint;

  /// No description provided for @budgetCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get budgetCurrency;

  /// No description provided for @budgetCurrencyNpr.
  ///
  /// In en, this message translates to:
  /// **'NPR - Nepalese Rupee'**
  String get budgetCurrencyNpr;

  /// No description provided for @budgetCurrencyUsd.
  ///
  /// In en, this message translates to:
  /// **'USD - US Dollar'**
  String get budgetCurrencyUsd;

  /// No description provided for @budgetCurrencyInr.
  ///
  /// In en, this message translates to:
  /// **'INR - Indian Rupee'**
  String get budgetCurrencyInr;

  /// No description provided for @budgetCurrencyEur.
  ///
  /// In en, this message translates to:
  /// **'EUR - Euro'**
  String get budgetCurrencyEur;

  /// No description provided for @budgetCurrencyGbp.
  ///
  /// In en, this message translates to:
  /// **'GBP - British Pound'**
  String get budgetCurrencyGbp;

  /// No description provided for @budgetDomesticNpr.
  ///
  /// In en, this message translates to:
  /// **'Domestic tourists plan and pay in NPR.'**
  String get budgetDomesticNpr;

  /// No description provided for @budgetTotal.
  ///
  /// In en, this message translates to:
  /// **'Total Budget'**
  String get budgetTotal;

  /// No description provided for @budgetEnterTotal.
  ///
  /// In en, this message translates to:
  /// **'Enter your total budget'**
  String get budgetEnterTotal;

  /// No description provided for @budgetInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid budget amount'**
  String get budgetInvalid;

  /// No description provided for @budgetTripProfile.
  ///
  /// In en, this message translates to:
  /// **'Trip Profile'**
  String get budgetTripProfile;

  /// No description provided for @budgetTouristType.
  ///
  /// In en, this message translates to:
  /// **'Tourist type'**
  String get budgetTouristType;

  /// No description provided for @budgetAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get budgetAge;

  /// No description provided for @budgetTravellerAges.
  ///
  /// In en, this message translates to:
  /// **'Traveller ages'**
  String get budgetTravellerAges;

  /// No description provided for @budgetTravelType.
  ///
  /// In en, this message translates to:
  /// **'Travel type'**
  String get budgetTravelType;

  /// No description provided for @budgetTravellers.
  ///
  /// In en, this message translates to:
  /// **'Travellers'**
  String get budgetTravellers;

  /// No description provided for @budgetPackageEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimated total for {title}: {total} (package NPR {price} + transport + activities).'**
  String budgetPackageEstimate(String title, String total, String price);

  /// No description provided for @destTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Destination'**
  String get destTitle;

  /// No description provided for @destHeading.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Destination'**
  String get destHeading;

  /// No description provided for @destHint.
  ///
  /// In en, this message translates to:
  /// **'Where would you like to journey in Nepal? Pick a destination and we\'ll tailor the rest of your trip around it.'**
  String get destHint;

  /// No description provided for @destPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular Destinations'**
  String get destPopular;

  /// No description provided for @destTapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a destination to select it.'**
  String get destTapHint;

  /// No description provided for @destNone.
  ///
  /// In en, this message translates to:
  /// **'No destinations available yet.'**
  String get destNone;

  /// No description provided for @destEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimated total for this trip: {total}.'**
  String destEstimate(String total);

  /// No description provided for @destIncreaseBudget.
  ///
  /// In en, this message translates to:
  /// **'Increase the budget above or choose a shorter trip.'**
  String get destIncreaseBudget;

  /// No description provided for @commonTransportation.
  ///
  /// In en, this message translates to:
  /// **'Transportation'**
  String get commonTransportation;

  /// No description provided for @commonContinueToRoute.
  ///
  /// In en, this message translates to:
  /// **'Continue to Route Builder'**
  String get commonContinueToRoute;

  /// No description provided for @transportHint.
  ///
  /// In en, this message translates to:
  /// **'Choose from the transportation options available for your selected destination to plan your journey.'**
  String get transportHint;

  /// No description provided for @transportOptions.
  ///
  /// In en, this message translates to:
  /// **'Available Options'**
  String get transportOptions;

  /// No description provided for @transportOptionsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap an option to record your selection.'**
  String get transportOptionsHint;

  /// No description provided for @transportNone.
  ///
  /// In en, this message translates to:
  /// **'No transportation options are available for this destination yet.'**
  String get transportNone;

  /// No description provided for @transportAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get transportAvailable;

  /// No description provided for @seasonSpring.
  ///
  /// In en, this message translates to:
  /// **'Spring'**
  String get seasonSpring;

  /// No description provided for @seasonMonsoon.
  ///
  /// In en, this message translates to:
  /// **'Monsoon'**
  String get seasonMonsoon;

  /// No description provided for @seasonAutumn.
  ///
  /// In en, this message translates to:
  /// **'Autumn'**
  String get seasonAutumn;

  /// No description provided for @seasonWinter.
  ///
  /// In en, this message translates to:
  /// **'Winter'**
  String get seasonWinter;

  /// No description provided for @seasonPeak.
  ///
  /// In en, this message translates to:
  /// **'Peak'**
  String get seasonPeak;

  /// No description provided for @suitabilityHigh.
  ///
  /// In en, this message translates to:
  /// **'Highly Suitable'**
  String get suitabilityHigh;

  /// No description provided for @suitabilitySuitable.
  ///
  /// In en, this message translates to:
  /// **'Suitable'**
  String get suitabilitySuitable;

  /// No description provided for @suitabilityModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderately Suitable'**
  String get suitabilityModerate;

  /// No description provided for @suitabilityLess.
  ///
  /// In en, this message translates to:
  /// **'Less Suitable'**
  String get suitabilityLess;

  /// No description provided for @seasonName.
  ///
  /// In en, this message translates to:
  /// **'{season} Season'**
  String seasonName(String season);

  /// No description provided for @seasonTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip Overview'**
  String get seasonTitle;

  /// No description provided for @seasonHeading.
  ///
  /// In en, this message translates to:
  /// **'Your Trip Overview'**
  String get seasonHeading;

  /// No description provided for @seasonIntro.
  ///
  /// In en, this message translates to:
  /// **'Yatra has prepared your trip based on your selections. Review it before building your route.'**
  String get seasonIntro;

  /// No description provided for @seasonTravelDates.
  ///
  /// In en, this message translates to:
  /// **'Travel dates'**
  String get seasonTravelDates;

  /// No description provided for @seasonTripDuration.
  ///
  /// In en, this message translates to:
  /// **'Trip duration'**
  String get seasonTripDuration;

  /// No description provided for @seasonAges.
  ///
  /// In en, this message translates to:
  /// **'Ages'**
  String get seasonAges;

  /// No description provided for @seasonBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get seasonBudget;

  /// No description provided for @seasonAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Season Analysis'**
  String get seasonAnalysis;

  /// No description provided for @seasonCostOverview.
  ///
  /// In en, this message translates to:
  /// **'Cost Overview'**
  String get seasonCostOverview;

  /// No description provided for @seasonAdvisory.
  ///
  /// In en, this message translates to:
  /// **'Season Advisory'**
  String get seasonAdvisory;

  /// No description provided for @seasonEstimatedTotal.
  ///
  /// In en, this message translates to:
  /// **'Estimated total'**
  String get seasonEstimatedTotal;

  /// No description provided for @seasonStayNights.
  ///
  /// In en, this message translates to:
  /// **'Stay ({count, plural, =1{1 night} other{{count} nights}})'**
  String seasonStayNights(int count);

  /// No description provided for @seasonPricing.
  ///
  /// In en, this message translates to:
  /// **'Seasonal pricing'**
  String get seasonPricing;

  /// No description provided for @seasonPricingPeak.
  ///
  /// In en, this message translates to:
  /// **'{season} season: rooms, permits and transport typically cost the most. The estimate above is an average — actual prices may be higher.'**
  String seasonPricingPeak(String season);

  /// No description provided for @seasonPricingOff.
  ///
  /// In en, this message translates to:
  /// **'{season} season: prices for stays and activities are generally easier on the budget. The estimate above is an average for reference.'**
  String seasonPricingOff(String season);

  /// No description provided for @seasonDates.
  ///
  /// In en, this message translates to:
  /// **'Dates'**
  String get seasonDates;

  /// No description provided for @seasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Season'**
  String get seasonLabel;

  /// No description provided for @placesSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested Places'**
  String get placesSuggested;

  /// No description provided for @placesNone.
  ///
  /// In en, this message translates to:
  /// **'No places available for this destination yet.'**
  String get placesNone;

  /// No description provided for @placesEntryFee.
  ///
  /// In en, this message translates to:
  /// **'Entry Fee: {fee}'**
  String placesEntryFee(String fee);

  /// No description provided for @placesFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get placesFree;

  /// No description provided for @placesOpeningHoursValue.
  ///
  /// In en, this message translates to:
  /// **'Opening Hours: {hours}'**
  String placesOpeningHoursValue(String hours);

  /// No description provided for @packageAbout.
  ///
  /// In en, this message translates to:
  /// **'About this trip'**
  String get packageAbout;

  /// No description provided for @packageAboutHint.
  ///
  /// In en, this message translates to:
  /// **'A closer look at what this trip includes.'**
  String get packageAboutHint;

  /// No description provided for @packageHighlights.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get packageHighlights;

  /// No description provided for @packageIncludedPlaces.
  ///
  /// In en, this message translates to:
  /// **'Included Places'**
  String get packageIncludedPlaces;

  /// No description provided for @packagePlacesHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a place to see more details.'**
  String get packagePlacesHint;

  /// No description provided for @packagePlan.
  ///
  /// In en, this message translates to:
  /// **'Plan This Package'**
  String get packagePlan;

  /// No description provided for @packageDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get packageDifficulty;

  /// No description provided for @packagePrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get packagePrice;

  /// No description provided for @packageDomesticPrice.
  ///
  /// In en, this message translates to:
  /// **'Domestic Price'**
  String get packageDomesticPrice;

  /// No description provided for @packageInternationalPrice.
  ///
  /// In en, this message translates to:
  /// **'International Price'**
  String get packageInternationalPrice;

  /// No description provided for @placeAbout.
  ///
  /// In en, this message translates to:
  /// **'About This Place'**
  String get placeAbout;

  /// No description provided for @placeVisitorInfo.
  ///
  /// In en, this message translates to:
  /// **'Visitor Information'**
  String get placeVisitorInfo;

  /// No description provided for @placeOpeningHours.
  ///
  /// In en, this message translates to:
  /// **'Opening Hours'**
  String get placeOpeningHours;

  /// No description provided for @placeHowToGet.
  ///
  /// In en, this message translates to:
  /// **'How to Get There'**
  String get placeHowToGet;

  /// No description provided for @placeRecommendedTrip.
  ///
  /// In en, this message translates to:
  /// **'Recommended Trip'**
  String get placeRecommendedTrip;

  /// No description provided for @placeEntryFee.
  ///
  /// In en, this message translates to:
  /// **'Entry Fee'**
  String get placeEntryFee;

  /// No description provided for @placeEntryFeeDomestic.
  ///
  /// In en, this message translates to:
  /// **'Entry Fee (Domestic)'**
  String get placeEntryFeeDomestic;

  /// No description provided for @placeEntryFeeInternational.
  ///
  /// In en, this message translates to:
  /// **'Entry Fee (International)'**
  String get placeEntryFeeInternational;

  /// No description provided for @boardLocalKathmandu.
  ///
  /// In en, this message translates to:
  /// **'Explore Kathmandu and nearby Kathmandu Valley attractions without travelling to another city.'**
  String get boardLocalKathmandu;

  /// No description provided for @boardLocalPokhara.
  ///
  /// In en, this message translates to:
  /// **'Explore Pokhara and nearby attractions without travelling to another city.'**
  String get boardLocalPokhara;

  /// No description provided for @boardLocalChitwan.
  ///
  /// In en, this message translates to:
  /// **'Explore Chitwan and nearby attractions without travelling to another city.'**
  String get boardLocalChitwan;

  /// No description provided for @boardLocalGeneric.
  ///
  /// In en, this message translates to:
  /// **'Explore local attractions without travelling to another destination.'**
  String get boardLocalGeneric;

  /// No description provided for @boardPlacesKathmandu.
  ///
  /// In en, this message translates to:
  /// **'Kathmandu Durbar Square, Swayambhunath, Pashupatinath, Boudhanath and more.'**
  String get boardPlacesKathmandu;

  /// No description provided for @boardPlacesPokhara.
  ///
  /// In en, this message translates to:
  /// **'Phewa Lake, Davis Falls, World Peace Pagoda, Sarangkot and more.'**
  String get boardPlacesPokhara;

  /// No description provided for @boardPlacesChitwan.
  ///
  /// In en, this message translates to:
  /// **'Chitwan National Park, Sauraha, Rapti River, Tharu culture and more.'**
  String get boardPlacesChitwan;

  /// No description provided for @boardPlacesGeneric.
  ///
  /// In en, this message translates to:
  /// **'Explore recommended local attractions.'**
  String get boardPlacesGeneric;

  /// No description provided for @boardTripTypeHint.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to go and come back.'**
  String get boardTripTypeHint;

  /// No description provided for @boardOneWay.
  ///
  /// In en, this message translates to:
  /// **'One Way'**
  String get boardOneWay;

  /// No description provided for @boardOneWayHint.
  ///
  /// In en, this message translates to:
  /// **'Travel to your destination only'**
  String get boardOneWayHint;

  /// No description provided for @boardRoundTrip.
  ///
  /// In en, this message translates to:
  /// **'Round Trip'**
  String get boardRoundTrip;

  /// No description provided for @boardRoundTripHint.
  ///
  /// In en, this message translates to:
  /// **'Plan your return journey too'**
  String get boardRoundTripHint;

  /// No description provided for @boardAutoReturn.
  ///
  /// In en, this message translates to:
  /// **'Automatic Return'**
  String get boardAutoReturn;

  /// No description provided for @boardCustomReturn.
  ///
  /// In en, this message translates to:
  /// **'Custom Return'**
  String get boardCustomReturn;

  /// No description provided for @boardAutoReturnHint.
  ///
  /// In en, this message translates to:
  /// **'Return using the reverse of your outgoing route.'**
  String get boardAutoReturnHint;

  /// No description provided for @boardCustomReturnHint.
  ///
  /// In en, this message translates to:
  /// **'Choose different places to visit on your way back.'**
  String get boardCustomReturnHint;

  /// No description provided for @boardAutoReturnNote.
  ///
  /// In en, this message translates to:
  /// **'Automatic return uses your outgoing route in reverse.'**
  String get boardAutoReturnNote;

  /// No description provided for @boardCustomReturnTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom Return Journey'**
  String get boardCustomReturnTitle;

  /// No description provided for @boardUseAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Use Automatic'**
  String get boardUseAutomatic;

  /// No description provided for @boardReturningFrom.
  ///
  /// In en, this message translates to:
  /// **'Returning from: {dest}'**
  String boardReturningFrom(String dest);

  /// No description provided for @boardReturningTo.
  ///
  /// In en, this message translates to:
  /// **'Returning to: {place}'**
  String boardReturningTo(String place);

  /// No description provided for @boardCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current location: {place}'**
  String boardCurrentLocation(String place);

  /// No description provided for @boardWhereNext.
  ///
  /// In en, this message translates to:
  /// **'Where do you want to go next?'**
  String get boardWhereNext;

  /// No description provided for @boardChooseReturnNext.
  ///
  /// In en, this message translates to:
  /// **'Choose next return destination'**
  String get boardChooseReturnNext;

  /// No description provided for @boardHowTravel.
  ///
  /// In en, this message translates to:
  /// **'How will you travel?'**
  String get boardHowTravel;

  /// No description provided for @boardChooseTransport.
  ///
  /// In en, this message translates to:
  /// **'Choose transportation'**
  String get boardChooseTransport;

  /// No description provided for @boardAddReturn.
  ///
  /// In en, this message translates to:
  /// **'Add to Return Journey'**
  String get boardAddReturn;

  /// No description provided for @boardContinueReturn.
  ///
  /// In en, this message translates to:
  /// **'Continue planning your return until you reach {place}.'**
  String boardContinueReturn(String place);

  /// No description provided for @boardYourReturn.
  ///
  /// In en, this message translates to:
  /// **'Your Return Journey'**
  String get boardYourReturn;

  /// No description provided for @boardLegStay.
  ///
  /// In en, this message translates to:
  /// **'{transport} • Stay: {count, plural, =1{1 day} other{{count} days}}'**
  String boardLegStay(String transport, int count);

  /// No description provided for @boardRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get boardRemove;

  /// No description provided for @boardTooShort.
  ///
  /// In en, this message translates to:
  /// **'This plan needs at least {minimum} days, but your selected dates provide {days} days.'**
  String boardTooShort(int minimum, int days);

  /// No description provided for @boardHowExplore.
  ///
  /// In en, this message translates to:
  /// **'How will you explore locally?'**
  String get boardHowExplore;

  /// No description provided for @boardHowExploreHint.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to travel between the recommended local attractions.'**
  String get boardHowExploreHint;

  /// No description provided for @boardLocalTransport.
  ///
  /// In en, this message translates to:
  /// **'Local transportation: {mode}'**
  String boardLocalTransport(String mode);

  /// No description provided for @boardFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get boardFrom;

  /// No description provided for @boardTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get boardTo;

  /// No description provided for @boardTransportLeg.
  ///
  /// In en, this message translates to:
  /// **'Transportation: {from} → {to}'**
  String boardTransportLeg(String from, String to);

  /// No description provided for @boardSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected: {value}'**
  String boardSelected(String value);

  /// No description provided for @boardExploreLocally.
  ///
  /// In en, this message translates to:
  /// **'Explore {place} Locally'**
  String boardExploreLocally(String place);

  /// No description provided for @boardLocalSelected.
  ///
  /// In en, this message translates to:
  /// **'Local Exploration Selected'**
  String get boardLocalSelected;

  /// No description provided for @boardLocalSelectedHint.
  ///
  /// In en, this message translates to:
  /// **'Local exploration selected. Choose how you want to travel around {place}.'**
  String boardLocalSelectedHint(String place);

  /// No description provided for @boardTravelInstead.
  ///
  /// In en, this message translates to:
  /// **'Travel from another location instead'**
  String get boardTravelInstead;

  /// No description provided for @boardSelectStart.
  ///
  /// In en, this message translates to:
  /// **'Select start'**
  String get boardSelectStart;

  /// No description provided for @boardBoardingPoint.
  ///
  /// In en, this message translates to:
  /// **'Boarding Point'**
  String get boardBoardingPoint;

  /// No description provided for @boardWhereBegin.
  ///
  /// In en, this message translates to:
  /// **'Where does your journey begin?'**
  String get boardWhereBegin;

  /// No description provided for @boardChooseStart.
  ///
  /// In en, this message translates to:
  /// **'Choose where you want to start'**
  String get boardChooseStart;

  /// No description provided for @boardStartHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a starting location and then build your journey one leg at a time.'**
  String get boardStartHint;

  /// No description provided for @boardChangeRoute.
  ///
  /// In en, this message translates to:
  /// **'Change Route'**
  String get boardChangeRoute;

  /// No description provided for @boardChooseTransportTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Transportation'**
  String get boardChooseTransportTitle;

  /// No description provided for @boardChooseYourTransport.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Transportation'**
  String get boardChooseYourTransport;

  /// No description provided for @boardExploringLocally.
  ///
  /// In en, this message translates to:
  /// **'You are exploring {place} locally.'**
  String boardExploringLocally(String place);

  /// No description provided for @boardBuildRoute.
  ///
  /// In en, this message translates to:
  /// **'Build your route to {dest} and pick how you get there — every leg, your way.'**
  String boardBuildRoute(String dest);

  /// No description provided for @boardLocalOrTravel.
  ///
  /// In en, this message translates to:
  /// **'Choose local exploration or travel here from another location.'**
  String get boardLocalOrTravel;

  /// No description provided for @boardOr.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get boardOr;

  /// No description provided for @boardFromTo.
  ///
  /// In en, this message translates to:
  /// **'From {from} to {dest}.'**
  String boardFromTo(String from, String dest);

  /// No description provided for @boardNextStop.
  ///
  /// In en, this message translates to:
  /// **'Next stop'**
  String get boardNextStop;

  /// No description provided for @boardChooseNext.
  ///
  /// In en, this message translates to:
  /// **'Choose next location'**
  String get boardChooseNext;

  /// No description provided for @boardAddLeg.
  ///
  /// In en, this message translates to:
  /// **'Add Route Leg'**
  String get boardAddLeg;

  /// No description provided for @boardRemoveLeg.
  ///
  /// In en, this message translates to:
  /// **'Remove Last Leg'**
  String get boardRemoveLeg;

  /// No description provided for @boardStayDays.
  ///
  /// In en, this message translates to:
  /// **'Stay / Exploration Days'**
  String get boardStayDays;

  /// No description provided for @boardStayDaysHint.
  ///
  /// In en, this message translates to:
  /// **'How many days will you spend staying at each arrival on your route?'**
  String get boardStayDaysHint;

  /// No description provided for @boardReturnJourney.
  ///
  /// In en, this message translates to:
  /// **'Return Journey'**
  String get boardReturnJourney;

  /// No description provided for @boardReturnRoute.
  ///
  /// In en, this message translates to:
  /// **'{dest} → {place}.'**
  String boardReturnRoute(String dest, String place);

  /// No description provided for @boardLocalReady.
  ///
  /// In en, this message translates to:
  /// **'Local exploration of {place} is ready. You will explore by {mode}.'**
  String boardLocalReady(String place, String mode);

  /// No description provided for @boardReached.
  ///
  /// In en, this message translates to:
  /// **'You have reached {dest}.'**
  String boardReached(String dest);

  /// No description provided for @boardReturnComplete.
  ///
  /// In en, this message translates to:
  /// **'Return journey complete.'**
  String get boardReturnComplete;

  /// No description provided for @boardExplorationDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day of exploration} other{{count} days of exploration}}'**
  String boardExplorationDays(int count);

  /// No description provided for @boardCostSummary.
  ///
  /// In en, this message translates to:
  /// **'Route Cost Summary'**
  String get boardCostSummary;

  /// No description provided for @boardTransportTotal.
  ///
  /// In en, this message translates to:
  /// **'Transport total'**
  String get boardTransportTotal;

  /// No description provided for @boardTripTotal.
  ///
  /// In en, this message translates to:
  /// **'Estimated trip total'**
  String get boardTripTotal;

  /// No description provided for @boardYourBudget.
  ///
  /// In en, this message translates to:
  /// **'Your budget'**
  String get boardYourBudget;

  /// No description provided for @recNoAttractions.
  ///
  /// In en, this message translates to:
  /// **'No attractions are available to add.'**
  String get recNoAttractions;

  /// No description provided for @recAddAttractionTitle.
  ///
  /// In en, this message translates to:
  /// **'Add an attraction'**
  String get recAddAttractionTitle;

  /// No description provided for @recEditPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Trip Plan?'**
  String get recEditPlanTitle;

  /// No description provided for @recEditPlanBody.
  ///
  /// In en, this message translates to:
  /// **'You will return to the planning screens. Your saved itinerary edits are kept for this trip.'**
  String get recEditPlanBody;

  /// No description provided for @recStay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get recStay;

  /// No description provided for @recEditPlan.
  ///
  /// In en, this message translates to:
  /// **'Edit Trip Plan'**
  String get recEditPlan;

  /// No description provided for @recYourJourney.
  ///
  /// In en, this message translates to:
  /// **'Your Journey'**
  String get recYourJourney;

  /// No description provided for @recRecommendedJourney.
  ///
  /// In en, this message translates to:
  /// **'Your Recommended Journey'**
  String get recRecommendedJourney;

  /// No description provided for @recIntro.
  ///
  /// In en, this message translates to:
  /// **'This itinerary has been personalized from your trip preferences — destination, dates, budget and travel style.'**
  String get recIntro;

  /// No description provided for @recOverallSuitability.
  ///
  /// In en, this message translates to:
  /// **'Overall Trip Suitability'**
  String get recOverallSuitability;

  /// No description provided for @recSuitabilityHint.
  ///
  /// In en, this message translates to:
  /// **'A summary of how well this trip fits your selections.'**
  String get recSuitabilityHint;

  /// No description provided for @recBudgetWarning.
  ///
  /// In en, this message translates to:
  /// **'Budget Warning'**
  String get recBudgetWarning;

  /// No description provided for @recBudgetCheck.
  ///
  /// In en, this message translates to:
  /// **'Budget Check'**
  String get recBudgetCheck;

  /// No description provided for @recSuitability.
  ///
  /// In en, this message translates to:
  /// **'Suitability'**
  String get recSuitability;

  /// No description provided for @recTravelRoute.
  ///
  /// In en, this message translates to:
  /// **'Your Travel Route'**
  String get recTravelRoute;

  /// No description provided for @recLocalExplorationIn.
  ///
  /// In en, this message translates to:
  /// **'Local exploration in {dest}'**
  String recLocalExplorationIn(String dest);

  /// No description provided for @recAlreadyThere.
  ///
  /// In en, this message translates to:
  /// **'You are already in {dest} — exploring the area locally, with no intercity transportation required.'**
  String recAlreadyThere(String dest);

  /// No description provided for @recStopsIn.
  ///
  /// In en, this message translates to:
  /// **'Recommendations include stops in: {places}'**
  String recStopsIn(String places);

  /// No description provided for @recSelectedDuration.
  ///
  /// In en, this message translates to:
  /// **'Selected Duration'**
  String get recSelectedDuration;

  /// No description provided for @recRecommendedDuration.
  ///
  /// In en, this message translates to:
  /// **'Recommended Travel Duration'**
  String get recRecommendedDuration;

  /// No description provided for @recRemainingDays.
  ///
  /// In en, this message translates to:
  /// **'What About the Remaining Days?'**
  String get recRemainingDays;

  /// No description provided for @recMoreDestinations.
  ///
  /// In en, this message translates to:
  /// **'Additional Destination Suggestions'**
  String get recMoreDestinations;

  /// No description provided for @recDayByDay.
  ///
  /// In en, this message translates to:
  /// **'Your Day-by-Day Plan'**
  String get recDayByDay;

  /// No description provided for @recDayByDayHint.
  ///
  /// In en, this message translates to:
  /// **'A day-by-day breakdown of your journey and sightseeing.'**
  String get recDayByDayHint;

  /// No description provided for @recEditItinerary.
  ///
  /// In en, this message translates to:
  /// **'Edit Itinerary'**
  String get recEditItinerary;

  /// No description provided for @recNoRoutePlan.
  ///
  /// In en, this message translates to:
  /// **'No route plan is currently available.'**
  String get recNoRoutePlan;

  /// No description provided for @recWhyThisTrip.
  ///
  /// In en, this message translates to:
  /// **'Why This Trip?'**
  String get recWhyThisTrip;

  /// No description provided for @recPlacesToVisit.
  ///
  /// In en, this message translates to:
  /// **'Places You Can Visit'**
  String get recPlacesToVisit;

  /// No description provided for @recPlacesHint.
  ///
  /// In en, this message translates to:
  /// **'Here are some places you can visit during your trip.'**
  String get recPlacesHint;

  /// No description provided for @recNoAttractionData.
  ///
  /// In en, this message translates to:
  /// **'No attraction data is currently available.'**
  String get recNoAttractionData;

  /// No description provided for @recDetailsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Details unavailable'**
  String get recDetailsUnavailable;

  /// No description provided for @recPlanAnother.
  ///
  /// In en, this message translates to:
  /// **'Plan Another Trip'**
  String get recPlanAnother;

  /// No description provided for @recCostHint.
  ///
  /// In en, this message translates to:
  /// **'Review the cost before submitting a booking request.'**
  String get recCostHint;

  /// No description provided for @recAccommodation.
  ///
  /// In en, this message translates to:
  /// **'Accommodation'**
  String get recAccommodation;

  /// No description provided for @recEstimateNote.
  ///
  /// In en, this message translates to:
  /// **'This is an estimate, not a payment. Submitting a booking request does not charge you anything.'**
  String get recEstimateNote;

  /// No description provided for @recBook.
  ///
  /// In en, this message translates to:
  /// **'Book This Itinerary'**
  String get recBook;

  /// No description provided for @recDayN.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String recDayN(int day);

  /// No description provided for @recMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get recMoveUp;

  /// No description provided for @recMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get recMoveDown;

  /// No description provided for @recEditText.
  ///
  /// In en, this message translates to:
  /// **'Edit text / note'**
  String get recEditText;

  /// No description provided for @recAddActivity.
  ///
  /// In en, this message translates to:
  /// **'Add Activity'**
  String get recAddActivity;

  /// No description provided for @recAddAttraction.
  ///
  /// In en, this message translates to:
  /// **'Add Attraction'**
  String get recAddAttraction;

  /// No description provided for @recEditingMode.
  ///
  /// In en, this message translates to:
  /// **'Editing Mode'**
  String get recEditingMode;

  /// No description provided for @recEditingHint.
  ///
  /// In en, this message translates to:
  /// **'Refine each day\'s schedule, add or remove activities, and edit any title or note. Travel legs stay as planned and cannot be changed here.'**
  String get recEditingHint;

  /// No description provided for @recSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get recSaveChanges;

  /// No description provided for @recReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to Recommended'**
  String get recReset;

  /// No description provided for @recTravelLeg.
  ///
  /// In en, this message translates to:
  /// **'Travel · {from} → {to}'**
  String recTravelLeg(String from, String to);

  /// No description provided for @recViewInMaps.
  ///
  /// In en, this message translates to:
  /// **'View in Google Maps'**
  String get recViewInMaps;

  /// No description provided for @recEditItem.
  ///
  /// In en, this message translates to:
  /// **'Edit Itinerary Item'**
  String get recEditItem;

  /// No description provided for @recItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get recItemTitle;

  /// No description provided for @recItemNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get recItemNote;

  /// No description provided for @tripStartsIn.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Starts tomorrow} other{Starts in {count} days}}'**
  String tripStartsIn(int count);

  /// No description provided for @tripDayOf.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of {total} · {left, plural, =0{last day} =1{1 day left} other{{left} days left}}'**
  String tripDayOf(int day, int total, int left);

  /// No description provided for @tripCompleted.
  ///
  /// In en, this message translates to:
  /// **'Trip completed'**
  String get tripCompleted;

  /// No description provided for @hazardTitle.
  ///
  /// In en, this message translates to:
  /// **'Travel alerts'**
  String get hazardTitle;

  /// No description provided for @hazardAvoid.
  ///
  /// In en, this message translates to:
  /// **'avoid this area'**
  String get hazardAvoid;

  /// No description provided for @hazardOpenMap.
  ///
  /// In en, this message translates to:
  /// **'Open in map'**
  String get hazardOpenMap;

  /// No description provided for @hazardLandslide.
  ///
  /// In en, this message translates to:
  /// **'Landslide'**
  String get hazardLandslide;

  /// No description provided for @hazardFlood.
  ///
  /// In en, this message translates to:
  /// **'Flood'**
  String get hazardFlood;

  /// No description provided for @hazardRoadBlock.
  ///
  /// In en, this message translates to:
  /// **'Road blocked'**
  String get hazardRoadBlock;

  /// No description provided for @hazardOther.
  ///
  /// In en, this message translates to:
  /// **'Disaster'**
  String get hazardOther;

  /// No description provided for @offlineMapsReady.
  ///
  /// In en, this message translates to:
  /// **'Save a map for offline use'**
  String get offlineMapsReady;

  /// No description provided for @offlineMapsIntro.
  ///
  /// In en, this message translates to:
  /// **'Do this on Wi-Fi before your trip. Google Maps keeps the area on your phone, so maps and directions work without internet in the mountains.'**
  String get offlineMapsIntro;

  /// No description provided for @offlineMapsStep1.
  ///
  /// In en, this message translates to:
  /// **'Tap your destination below. Google Maps opens on that area.'**
  String get offlineMapsStep1;

  /// No description provided for @offlineMapsStep2.
  ///
  /// In en, this message translates to:
  /// **'In Google Maps, tap your profile picture → Offline maps → Select your own map.'**
  String get offlineMapsStep2;

  /// No description provided for @offlineMapsStep3.
  ///
  /// In en, this message translates to:
  /// **'Move the blue box to cover where you will travel, then tap Download.'**
  String get offlineMapsStep3;

  /// No description provided for @offlineMapsStep4.
  ///
  /// In en, this message translates to:
  /// **'Saved maps expire after about a year; Google Maps updates them on Wi-Fi.'**
  String get offlineMapsStep4;

  /// No description provided for @offlineMapsOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open Google Maps. Install or update it from the Play Store.'**
  String get offlineMapsOpenFailed;

  /// No description provided for @sosConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Send Emergency SOS?'**
  String get sosConfirmTitle;

  /// No description provided for @sosConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Your current location and emergency message will be prepared for your emergency contact.'**
  String get sosConfirmBody;

  /// No description provided for @sosSend.
  ///
  /// In en, this message translates to:
  /// **'Send SOS'**
  String get sosSend;

  /// No description provided for @bookingCancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel Booking Request'**
  String get bookingCancelRequest;

  /// No description provided for @commonCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get commonCall;

  /// No description provided for @mapsOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to open Google Maps on this device.'**
  String get mapsOpenFailed;

  /// No description provided for @mapsOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'Map & Offline Access'**
  String get mapsOfflineTitle;

  /// No description provided for @mapsOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'Yatra uses Google Maps for navigation. If you may travel without internet, download the required area in Google Maps before your trip for offline use.'**
  String get mapsOfflineBody;

  /// No description provided for @mapsOpen.
  ///
  /// In en, this message translates to:
  /// **'Open Google Maps'**
  String get mapsOpen;

  /// No description provided for @transportBus.
  ///
  /// In en, this message translates to:
  /// **'Bus'**
  String get transportBus;

  /// No description provided for @transportLocalBus.
  ///
  /// In en, this message translates to:
  /// **'Local Bus'**
  String get transportLocalBus;

  /// No description provided for @transportFlight.
  ///
  /// In en, this message translates to:
  /// **'Flight'**
  String get transportFlight;

  /// No description provided for @transportJeep.
  ///
  /// In en, this message translates to:
  /// **'Jeep'**
  String get transportJeep;

  /// No description provided for @transportMotorbike.
  ///
  /// In en, this message translates to:
  /// **'Motorbike'**
  String get transportMotorbike;

  /// No description provided for @transportPrivateVehicle.
  ///
  /// In en, this message translates to:
  /// **'Private Vehicle'**
  String get transportPrivateVehicle;

  /// No description provided for @transportTrek.
  ///
  /// In en, this message translates to:
  /// **'Trek'**
  String get transportTrek;

  /// No description provided for @transportWalking.
  ///
  /// In en, this message translates to:
  /// **'Walking'**
  String get transportWalking;

  /// No description provided for @transportTaxi.
  ///
  /// In en, this message translates to:
  /// **'Taxi'**
  String get transportTaxi;

  /// No description provided for @localWalkingDesc.
  ///
  /// In en, this message translates to:
  /// **'Explore nearby attractions on foot'**
  String get localWalkingDesc;

  /// No description provided for @localWalkingDetails.
  ///
  /// In en, this message translates to:
  /// **'Best for short distances and walking-friendly areas'**
  String get localWalkingDetails;

  /// No description provided for @localBusDesc.
  ///
  /// In en, this message translates to:
  /// **'Use local public bus services'**
  String get localBusDesc;

  /// No description provided for @localBusDetails.
  ///
  /// In en, this message translates to:
  /// **'Budget-friendly option for longer local journeys'**
  String get localBusDetails;

  /// No description provided for @localTaxiDesc.
  ///
  /// In en, this message translates to:
  /// **'Travel between attractions by taxi'**
  String get localTaxiDesc;

  /// No description provided for @localTaxiDetails.
  ///
  /// In en, this message translates to:
  /// **'Convenient and flexible for local sightseeing'**
  String get localTaxiDetails;

  /// No description provided for @localMotorbikeDesc.
  ///
  /// In en, this message translates to:
  /// **'Explore locally by motorbike'**
  String get localMotorbikeDesc;

  /// No description provided for @localMotorbikeDetails.
  ///
  /// In en, this message translates to:
  /// **'Suitable for experienced riders'**
  String get localMotorbikeDetails;

  /// No description provided for @localPrivateDesc.
  ///
  /// In en, this message translates to:
  /// **'Travel in a private car or vehicle'**
  String get localPrivateDesc;

  /// No description provided for @localPrivateDetails.
  ///
  /// In en, this message translates to:
  /// **'Comfortable option for families and groups'**
  String get localPrivateDetails;

  /// No description provided for @routeLocalTransport.
  ///
  /// In en, this message translates to:
  /// **'Local Transportation: {transport}'**
  String routeLocalTransport(Object transport);

  /// No description provided for @routeNoTransport.
  ///
  /// In en, this message translates to:
  /// **'No transportation selected'**
  String get routeNoTransport;

  /// No description provided for @routeExploreLocally.
  ///
  /// In en, this message translates to:
  /// **'Explore {destination} Locally'**
  String routeExploreLocally(Object destination);

  /// No description provided for @dayActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get dayActivity;

  /// No description provided for @dayUnknownAttraction.
  ///
  /// In en, this message translates to:
  /// **'Unknown attraction'**
  String get dayUnknownAttraction;

  /// No description provided for @dayRecommendedActivity.
  ///
  /// In en, this message translates to:
  /// **'Recommended activity'**
  String get dayRecommendedActivity;

  /// No description provided for @dayExploreExtra.
  ///
  /// In en, this message translates to:
  /// **'Spend extra time exploring {place} and its surroundings at your own pace'**
  String dayExploreExtra(Object place);

  /// No description provided for @dayEasyFamilyBreaks.
  ///
  /// In en, this message translates to:
  /// **'Easy family-friendly exploration with frequent rest breaks'**
  String get dayEasyFamilyBreaks;

  /// No description provided for @dayRestVeryYoung.
  ///
  /// In en, this message translates to:
  /// **'Rest day and light acclimatization suitable for a very young child'**
  String get dayRestVeryYoung;

  /// No description provided for @dayEasySightseeing.
  ///
  /// In en, this message translates to:
  /// **'Easy sightseeing and family-friendly exploration'**
  String get dayEasySightseeing;

  /// No description provided for @dayRestChildren.
  ///
  /// In en, this message translates to:
  /// **'Rest, easy exploration and acclimatization suitable for children'**
  String get dayRestChildren;

  /// No description provided for @dayEverestAcclim.
  ///
  /// In en, this message translates to:
  /// **'Acclimatization, rest and exploration of the Everest region'**
  String get dayEverestAcclim;

  /// No description provided for @dayNamche.
  ///
  /// In en, this message translates to:
  /// **'Acclimatization and exploration around Namche Bazaar'**
  String get dayNamche;

  /// No description provided for @dayTrekPrep.
  ///
  /// In en, this message translates to:
  /// **'Trekking preparation and exploration of the Everest region'**
  String get dayTrekPrep;

  /// No description provided for @dayRestReturn.
  ///
  /// In en, this message translates to:
  /// **'Rest, acclimatization and preparation for the return journey'**
  String get dayRestReturn;

  /// No description provided for @dayFinalEverest.
  ///
  /// In en, this message translates to:
  /// **'Final Everest region exploration and trek preparation'**
  String get dayFinalEverest;

  /// No description provided for @dayEverestNext.
  ///
  /// In en, this message translates to:
  /// **'Explore the Everest region and prepare for the next stage'**
  String get dayEverestNext;

  /// No description provided for @dayRestFamilyBreaks.
  ///
  /// In en, this message translates to:
  /// **'Rest, family-friendly activities and frequent breaks'**
  String get dayRestFamilyBreaks;

  /// No description provided for @dayEasyVeryYoung.
  ///
  /// In en, this message translates to:
  /// **'Easy local exploration suitable for a very young child'**
  String get dayEasyVeryYoung;

  /// No description provided for @dayEasyRegularRest.
  ///
  /// In en, this message translates to:
  /// **'Easy sightseeing, family-friendly activities and regular rest breaks'**
  String get dayEasyRegularRest;

  /// No description provided for @dayRestGroup.
  ///
  /// In en, this message translates to:
  /// **'Rest and easy local exploration suitable for the group'**
  String get dayRestGroup;

  /// No description provided for @budgetVerdictLow.
  ///
  /// In en, this message translates to:
  /// **'Budget Too Low'**
  String get budgetVerdictLow;

  /// No description provided for @budgetVerdictOk.
  ///
  /// In en, this message translates to:
  /// **'Budget Sufficient'**
  String get budgetVerdictOk;

  /// No description provided for @budgetVerdictHigh.
  ///
  /// In en, this message translates to:
  /// **'Budget More Than Enough'**
  String get budgetVerdictHigh;

  /// No description provided for @budgetMsgLow.
  ///
  /// In en, this message translates to:
  /// **'Your budget of {budget} is not enough for this trip. The estimated total is {total}. You are about {shortfall} short. Consider increasing your budget or reducing optional expenses.'**
  String budgetMsgLow(Object budget, Object total, Object shortfall);

  /// No description provided for @budgetMsgOk.
  ///
  /// In en, this message translates to:
  /// **'Your budget of {budget} is suitable for this trip (estimated {total}). You have enough for the journey and the recommended comfort level.'**
  String budgetMsgOk(Object budget, Object total);

  /// No description provided for @budgetMsgHigh.
  ///
  /// In en, this message translates to:
  /// **'Your budget of {budget} exceeds the estimated {total} by about {spare}. You have significant room for upgrades or extra activities.'**
  String budgetMsgHigh(Object budget, Object total, Object spare);

  /// No description provided for @budgetMinShortfall.
  ///
  /// In en, this message translates to:
  /// **'Your budget is not enough for this trip.\nYour budget: {budget}\nEstimated minimum: {minimum}\nAdditional amount needed: {shortfall}.\nIncrease your budget or adjust your trip.'**
  String budgetMinShortfall(Object budget, Object minimum, Object shortfall);

  /// No description provided for @seasonMsgMustangMonsoon.
  ///
  /// In en, this message translates to:
  /// **'Monsoon can bring rainfall, difficult road conditions and possible landslides. Travel may require extra planning.'**
  String get seasonMsgMustangMonsoon;

  /// No description provided for @seasonMsgMustangGood.
  ///
  /// In en, this message translates to:
  /// **'{season} is generally a favorable period for visiting Mustang.'**
  String seasonMsgMustangGood(Object season);

  /// No description provided for @seasonMsgMustangWinter.
  ///
  /// In en, this message translates to:
  /// **'Winter can bring colder temperatures and challenging conditions in higher areas. Check local conditions before travelling.'**
  String get seasonMsgMustangWinter;

  /// No description provided for @seasonMsgPokharaMonsoon.
  ///
  /// In en, this message translates to:
  /// **'Rain may affect outdoor activities and visibility. Plan activities with weather conditions in mind.'**
  String get seasonMsgPokharaMonsoon;

  /// No description provided for @seasonMsgPokharaOk.
  ///
  /// In en, this message translates to:
  /// **'{season} can be a good time to visit Pokhara. Check the weather before outdoor activities.'**
  String seasonMsgPokharaOk(Object season);

  /// No description provided for @seasonMsgChitwanMonsoon.
  ///
  /// In en, this message translates to:
  /// **'Rain can affect outdoor activities and safari conditions.'**
  String get seasonMsgChitwanMonsoon;

  /// No description provided for @seasonMsgChitwanOk.
  ///
  /// In en, this message translates to:
  /// **'{season} can be a suitable period for visiting Chitwan.'**
  String seasonMsgChitwanOk(Object season);

  /// No description provided for @seasonMsgTrekMonsoon.
  ///
  /// In en, this message translates to:
  /// **'Rain, clouds and trail conditions can make trekking more challenging during monsoon.'**
  String get seasonMsgTrekMonsoon;

  /// No description provided for @seasonMsgTrekGood.
  ///
  /// In en, this message translates to:
  /// **'{season} is generally a favorable trekking period. Always check current trail and weather conditions.'**
  String seasonMsgTrekGood(Object season);

  /// No description provided for @seasonMsgTrekCold.
  ///
  /// In en, this message translates to:
  /// **'{season} may bring colder conditions at higher elevations. Preparation and current weather information are important.'**
  String seasonMsgTrekCold(Object season);

  /// No description provided for @seasonMsgKathmandu.
  ///
  /// In en, this message translates to:
  /// **'{season} can be a suitable time to explore Kathmandu. Check the weather when planning outdoor activities.'**
  String seasonMsgKathmandu(Object season);

  /// No description provided for @recDaysRange.
  ///
  /// In en, this message translates to:
  /// **'{minimum}-{maximum} days'**
  String recDaysRange(Object minimum, Object maximum);

  /// No description provided for @recTripTitle.
  ///
  /// In en, this message translates to:
  /// **'Recommended {time} Trip'**
  String recTripTitle(Object time);

  /// No description provided for @recDurationFor.
  ///
  /// In en, this message translates to:
  /// **'For {destination}, we recommend {time}.'**
  String recDurationFor(Object destination, Object time);

  /// No description provided for @recDurationTooShortTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip Duration Is Too Short'**
  String get recDurationTooShortTitle;

  /// No description provided for @recDurationExtraTitle.
  ///
  /// In en, this message translates to:
  /// **'You Have Extra Days'**
  String get recDurationExtraTitle;

  /// No description provided for @recDurationTitle.
  ///
  /// In en, this message translates to:
  /// **'Recommended Duration'**
  String get recDurationTitle;

  /// No description provided for @recDurationShort.
  ///
  /// In en, this message translates to:
  /// **'You have {selected} day(s), but the recommended trip needs at least {minimum} days. You need approximately {shortage} more day(s).'**
  String recDurationShort(Object selected, Object minimum, Object shortage);

  /// No description provided for @recDurationLong.
  ///
  /// In en, this message translates to:
  /// **'You have {selected} day(s). The actual journey uses about {minimum} day(s), leaving {extra} extra day(s) available for other destinations.'**
  String recDurationLong(Object selected, Object minimum, Object extra);

  /// No description provided for @recDurationFits.
  ///
  /// In en, this message translates to:
  /// **'Your selected {selected}-day duration fits the recommended travel duration.'**
  String recDurationFits(Object selected);

  /// No description provided for @recRemainingNone.
  ///
  /// In en, this message translates to:
  /// **'Your selected duration is already close to the recommended time for {destination}.'**
  String recRemainingNone(Object destination);

  /// No description provided for @recRemaining.
  ///
  /// In en, this message translates to:
  /// **'The {destination} journey uses about {minimum} day(s). You have {remaining} remaining day(s) from your {selected}-day trip. These days are not added to the {destination} itinerary. You can use them to explore other destinations in Nepal.'**
  String recRemaining(
    Object destination,
    Object minimum,
    Object remaining,
    Object selected,
  );

  /// No description provided for @recScoreExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get recScoreExcellent;

  /// No description provided for @recScoreVeryGood.
  ///
  /// In en, this message translates to:
  /// **'Very Good'**
  String get recScoreVeryGood;

  /// No description provided for @recScoreGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get recScoreGood;

  /// No description provided for @recScoreModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get recScoreModerate;

  /// No description provided for @recScoreCaution.
  ///
  /// In en, this message translates to:
  /// **'Needs Caution'**
  String get recScoreCaution;

  /// No description provided for @recFactorIntl.
  ///
  /// In en, this message translates to:
  /// **'The recommendation considers that international travellers may need additional attention to local transportation, acclimatization and travel conditions in Nepal.'**
  String get recFactorIntl;

  /// No description provided for @recFactorDomestic.
  ///
  /// In en, this message translates to:
  /// **'The recommendation considers that domestic travellers are travelling within Nepal and may already be familiar with local travel conditions.'**
  String get recFactorDomestic;

  /// No description provided for @recFactorSeason.
  ///
  /// In en, this message translates to:
  /// **'Travel suitability is based on the selected season and destination.'**
  String get recFactorSeason;

  /// No description provided for @recFactorRoute.
  ///
  /// In en, this message translates to:
  /// **'The selected route and transportation are included in the trip calculation.'**
  String get recFactorRoute;

  /// No description provided for @recFactorGroup.
  ///
  /// In en, this message translates to:
  /// **'The travelling group contains {adults} adult(s) and {children} child(ren).'**
  String recFactorGroup(Object adults, Object children);

  /// No description provided for @recFactorVeryYoung.
  ///
  /// In en, this message translates to:
  /// **'The itinerary is adjusted for a very young child by prioritizing easier activities, shorter sightseeing periods and additional rest.'**
  String get recFactorVeryYoung;

  /// No description provided for @recFactorChild.
  ///
  /// In en, this message translates to:
  /// **'The itinerary considers the child age by prioritizing family-friendly activities, moderate sightseeing and regular rest.'**
  String get recFactorChild;

  /// No description provided for @recFactorOlderChild.
  ///
  /// In en, this message translates to:
  /// **'The itinerary considers the child age and allows a wider range of moderate sightseeing activities.'**
  String get recFactorOlderChild;

  /// No description provided for @recFactorTeen.
  ///
  /// In en, this message translates to:
  /// **'The itinerary considers the teenager age and allows greater flexibility for activities and sightseeing.'**
  String get recFactorTeen;

  /// No description provided for @recFactorChildAges.
  ///
  /// In en, this message translates to:
  /// **'The individual child ages considered by the recommendation are: {ages}.'**
  String recFactorChildAges(Object ages);

  /// No description provided for @recFactorAdults.
  ///
  /// In en, this message translates to:
  /// **'All travellers are adults, so the itinerary can use a more flexible sightseeing schedule.'**
  String get recFactorAdults;

  /// No description provided for @recFactorSenior.
  ///
  /// In en, this message translates to:
  /// **'The itinerary considers senior travellers by allowing easier activities and rest periods.'**
  String get recFactorSenior;

  /// No description provided for @recFactorGroupSupport.
  ///
  /// In en, this message translates to:
  /// **'Travelling as a group can provide additional support during the journey.'**
  String get recFactorGroupSupport;

  /// No description provided for @recFactorSolo.
  ///
  /// In en, this message translates to:
  /// **'Solo travel requires additional attention to transportation and safety.'**
  String get recFactorSolo;

  /// No description provided for @recFactorMustang.
  ///
  /// In en, this message translates to:
  /// **'Mustang travel should account for changing mountain weather and road conditions.'**
  String get recFactorMustang;

  /// No description provided for @recFactorFamily.
  ///
  /// In en, this message translates to:
  /// **'Family travel benefits from allowing additional rest and flexible activities.'**
  String get recFactorFamily;

  /// No description provided for @recFactorMonsoonMustang.
  ///
  /// In en, this message translates to:
  /// **'Monsoon conditions may affect Mustang road travel and accessibility.'**
  String get recFactorMonsoonMustang;

  /// No description provided for @recReasonIntl.
  ///
  /// In en, this message translates to:
  /// **'The recommendation considers the needs of international travellers visiting Nepal, including local travel conditions and acclimatization.'**
  String get recReasonIntl;

  /// No description provided for @recReasonDomestic.
  ///
  /// In en, this message translates to:
  /// **'The recommendation considers that domestic travellers are travelling within Nepal and may have greater familiarity with local travel conditions.'**
  String get recReasonDomestic;

  /// No description provided for @recReasonGroup.
  ///
  /// In en, this message translates to:
  /// **'The trip is planned for {adults} adult(s) and {children} child(ren).'**
  String recReasonGroup(Object adults, Object children);

  /// No description provided for @recReasonVeryYoung.
  ///
  /// In en, this message translates to:
  /// **'The youngest child is {age} years old, so the itinerary prioritizes easy activities, shorter sightseeing periods and additional rest.'**
  String recReasonVeryYoung(Object age);

  /// No description provided for @recReasonYoung.
  ///
  /// In en, this message translates to:
  /// **'The youngest child is {age} years old, so the itinerary prioritizes family-friendly activities and regular rest.'**
  String recReasonYoung(Object age);

  /// No description provided for @recReasonOlder.
  ///
  /// In en, this message translates to:
  /// **'The youngest child is {age} years old, allowing a wider range of moderate sightseeing activities.'**
  String recReasonOlder(Object age);

  /// No description provided for @recReasonTeen.
  ///
  /// In en, this message translates to:
  /// **'The youngest traveller under 18 is {age} years old, so the itinerary allows greater flexibility for activities.'**
  String recReasonTeen(Object age);

  /// No description provided for @recReasonChildAges.
  ///
  /// In en, this message translates to:
  /// **'Individual child ages considered: {ages}.'**
  String recReasonChildAges(Object ages);

  /// No description provided for @recReasonRoute.
  ///
  /// In en, this message translates to:
  /// **'The recommended duration is calculated from your actual travel route.'**
  String get recReasonRoute;

  /// No description provided for @recReasonSeparate.
  ///
  /// In en, this message translates to:
  /// **'Transportation time and destination exploration time are calculated separately.'**
  String get recReasonSeparate;

  /// No description provided for @recReasonRoundTrip.
  ///
  /// In en, this message translates to:
  /// **'Your round-trip selection includes both the outbound and return journeys.'**
  String get recReasonRoundTrip;

  /// No description provided for @recReasonOneWay.
  ///
  /// In en, this message translates to:
  /// **'Your one-way selection calculates the journey to the destination without adding a return journey.'**
  String get recReasonOneWay;

  /// No description provided for @recReasonMustang.
  ///
  /// In en, this message translates to:
  /// **'Mustang requires additional time to explore attractions such as Jomsom, Kagbeni and Marpha.'**
  String get recReasonMustang;

  /// No description provided for @recReasonEverest.
  ///
  /// In en, this message translates to:
  /// **'Everest trips require additional time for trekking and acclimatization.'**
  String get recReasonEverest;

  /// No description provided for @recReasonFamily.
  ///
  /// In en, this message translates to:
  /// **'Family travel is considered with a more comfortable and flexible itinerary.'**
  String get recReasonFamily;

  /// No description provided for @recReasonNotExpanded.
  ///
  /// In en, this message translates to:
  /// **'The recommendation is not expanded just because the traveller has more available days.'**
  String get recReasonNotExpanded;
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
