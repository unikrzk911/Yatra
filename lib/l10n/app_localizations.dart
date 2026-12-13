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
  /// **'These features are coming with the offline-sync phase. This screen is a preview of the roadmap.'**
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

  /// No description provided for @offlineSavedPlans.
  ///
  /// In en, this message translates to:
  /// **'Saved Tour Plans'**
  String get offlineSavedPlans;

  /// No description provided for @offlineSavedPlansHint.
  ///
  /// In en, this message translates to:
  /// **'Keep your generated itineraries readable without data — route, stops, costs and your booked itinerary status.'**
  String get offlineSavedPlansHint;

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
