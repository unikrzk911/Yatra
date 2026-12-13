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

  @override
  String get authEmailRequired => 'इमेल आवश्यक छ';

  @override
  String get authEmailInvalid => 'मान्य इमेल ठेगाना लेख्नुहोस्';

  @override
  String get authPasswordRequired => 'पासवर्ड आवश्यक छ';

  @override
  String get authPasswordTooShort => 'पासवर्ड कम्तीमा ६ अक्षरको हुनुपर्छ';

  @override
  String get authEmailAddressInvalid => 'इमेल ठेगाना अमान्य छ।';

  @override
  String get authEmail => 'इमेल';

  @override
  String get authPassword => 'पासवर्ड';

  @override
  String get loginProfileLoadFailed =>
      'लगइन सफल भयो, तर तपाईंको प्रोफाइल लोड हुन सकेन।';

  @override
  String get loginInvalidCredential => 'इमेल वा पासवर्ड गलत छ।';

  @override
  String get loginUserNotFound => 'यो इमेलमा कुनै खाता भेटिएन।';

  @override
  String get loginWrongPassword => 'पासवर्ड गलत छ।';

  @override
  String get loginUserDisabled => 'यो खाता निष्क्रिय गरिएको छ।';

  @override
  String get loginFailed => 'लगइन गर्न सकिएन।';

  @override
  String get loginTitle => 'फेरि स्वागत छ';

  @override
  String get loginSubtitle =>
      'आफ्नो यात्राको योजना जारी राख्न साइन इन गर्नुहोस्।';

  @override
  String get loginPasswordHint => 'आफ्नो पासवर्ड लेख्नुहोस्';

  @override
  String get loginForgotPassword => 'पासवर्ड बिर्सनुभयो?';

  @override
  String get loginSubmitting => 'लगइन हुँदैछ...';

  @override
  String get loginButton => 'लगइन';

  @override
  String get loginNoAccount => 'खाता छैन?';

  @override
  String get loginSignUp => 'साइन अप';

  @override
  String get loginResetNeedsEmail =>
      'माथि आफ्नो खाताको इमेल लेख्नुहोस्, अनि फेरि थिच्नुहोस्।';

  @override
  String loginResetSent(String email) {
    return '$email को खाता भए, पासवर्ड रिसेट लिङ्क पठाइँदैछ।';
  }

  @override
  String get loginResetFailed =>
      'रिसेट इमेल पठाउन सकिएन। कृपया फेरि प्रयास गर्नुहोस्।';

  @override
  String get signupNameRequired => 'पूरा नाम आवश्यक छ';

  @override
  String get signupNameTooShort => 'आफ्नो पूरा नाम लेख्नुहोस्';

  @override
  String get signupConfirmRequired => 'पासवर्ड पुष्टि गर्नुहोस्';

  @override
  String get signupPasswordMismatch => 'पासवर्डहरू मिलेनन्';

  @override
  String signupVerificationSent(String email) {
    return 'खाता बन्यो। हामीले $email मा प्रमाणीकरण लिङ्क पठाएका छौं। कृपया लगइन गर्नुहोस्।';
  }

  @override
  String get signupCreated => 'खाता बन्यो। कृपया लगइन गर्नुहोस्।';

  @override
  String get signupEmailInUse => 'यो इमेलमा पहिल्यै खाता छ।';

  @override
  String get signupWeakPassword => 'पासवर्ड धेरै कमजोर छ।';

  @override
  String get signupNotEnabled => 'इमेल/पासवर्ड साइन अप सक्षम गरिएको छैन।';

  @override
  String get commonNetworkError =>
      'नेटवर्क त्रुटि। कृपया इन्टरनेट जडान जाँच गर्नुहोस्।';

  @override
  String get signupFailed => 'खाता बनाउन सकिएन।';

  @override
  String get signupFailedRetry =>
      'खाता बनाउन सकिएन। कृपया फेरि प्रयास गर्नुहोस्।';

  @override
  String get signupTitle => 'आफ्नो खाता बनाउनुहोस्';

  @override
  String get signupSubtitle =>
      'यात्रामा सामेल हुनुहोस् र आफ्नो यात्राको योजना सुरु गर्नुहोस्।';

  @override
  String get signupFullName => 'पूरा नाम';

  @override
  String get signupFullNameHint => 'तपाईंको पूरा नाम';

  @override
  String get signupPasswordHint => 'कम्तीमा ६ अक्षर';

  @override
  String get signupConfirmPassword => 'पासवर्ड पुष्टि';

  @override
  String get signupConfirmHint => 'पासवर्ड फेरि लेख्नुहोस्';

  @override
  String get signupSubmitting => 'खाता बनाउँदै...';

  @override
  String get signupButton => 'खाता बनाउनुहोस्';

  @override
  String get signupHaveAccount => 'पहिल्यै खाता छ?';

  @override
  String get signupLogIn => 'लगइन गर्नुहोस्';

  @override
  String get touristSetupSelectPrompt =>
      'कृपया आफ्नो पर्यटक प्रकार छान्नुहोस्।';

  @override
  String touristSetupSaveFailed(String error) {
    return 'पर्यटक प्रकार सुरक्षित गर्न सकिएन: $error';
  }

  @override
  String get touristSetupTitle => 'तपाईंको बारेमा';

  @override
  String get touristTypeQuestion => 'तपाईं कस्तो प्रकारको पर्यटक हुनुहुन्छ?';

  @override
  String get touristTypeHelp =>
      'यसले यात्रालाई तपाईंको यात्रा अनुभव अनुकूल बनाउन मद्दत गर्छ।';

  @override
  String get touristTypeDomestic => 'आन्तरिक पर्यटक';

  @override
  String get touristTypeDomesticHint => 'म नेपालभित्रै यात्रा गर्दैछु।';

  @override
  String get touristTypeInternational => 'अन्तर्राष्ट्रिय पर्यटक';

  @override
  String get touristTypeInternationalHint =>
      'म अर्को देशबाट नेपाल घुम्न आएको छु।';

  @override
  String get commonContinue => 'जारी राख्नुहोस्';

  @override
  String get welcomeTitle => 'नेपाल पत्ता लगाउनुहोस्, एक पटकमा एउटा यात्रा।';

  @override
  String get welcomeSubtitle => 'नेपालभरको तपाईंको यात्रा यहाँबाट सुरु हुन्छ।';

  @override
  String get commonStartPlanning => 'योजना सुरु गर्नुहोस्';

  @override
  String get welcomeLogIn => 'पहिल्यै खाता छ? लगइन गर्नुहोस्';

  @override
  String get commonPlanYourTrip => 'आफ्नो यात्राको योजना बनाउनुहोस्';

  @override
  String get planTripTitle => 'आउनुहोस्, तपाईंको यात्राको योजना बनाऔं';

  @override
  String get planTripSubtitle =>
      'हामी तपाईंलाई नेपालका लागि व्यक्तिगत यात्रा योजना बनाउन मद्दत गर्छौं।';

  @override
  String get planTripCardTitle => 'व्यक्तिगत यात्रा योजना';

  @override
  String get planTripCardBody =>
      'आफ्नो यात्रा, रुचि, बजेट र यात्रा शैलीबारे बताउनुहोस्। त्यसपछि यात्राले उपयुक्त गन्तव्य र यात्रा योजना सुझाउनेछ।';

  @override
  String get splashTagline =>
      'नेपाल घुम्नुहोस्। आफ्नो यात्राको योजना बनाउनुहोस्।';

  @override
  String get homeProfile => 'प्रोफाइल';

  @override
  String get homeExploreDestinations => 'गन्तव्यहरू हेर्नुहोस्';

  @override
  String get homeExploreHint => 'प्याकेजहरू हेर्न गन्तव्यमा थिच्नुहोस्';

  @override
  String get homeNoDestinations => 'अहिले कुनै गन्तव्य उपलब्ध छैन।';

  @override
  String get homePopularPackages => 'लोकप्रिय प्याकेजहरू';

  @override
  String get homePopularHint => 'नेपालभरका छानिएका यात्राहरू';

  @override
  String get homeNoPackages => 'यो क्षेत्रमा अहिलेसम्म कुनै प्याकेज छैन।';

  @override
  String get homeTryAnother => 'अर्को गन्तव्य प्रयास गर्नुहोस्।';

  @override
  String get commonRetry => 'फेरि प्रयास गर्नुहोस्';

  @override
  String get homeHeroTitle => 'नेपाल घुम्नुहोस्।\nयात्राको योजना बनाउनुहोस्।';

  @override
  String get homeHeroSubtitle =>
      'सगरमाथाका पदमार्गदेखि चितवनका जंगलसम्म — आफ्नो उत्तम यात्रा बनाउनुहोस्।';

  @override
  String get homePlanOwnTrip => 'आफ्नै यात्राको योजना बनाउनुहोस्';

  @override
  String get homePlanOwnTripHint =>
      'आफ्नो यात्राका लागि व्यक्तिगत योजना पाउनुहोस्';

  @override
  String homePackageCount(int count) {
    return '$count प्याकेज';
  }

  @override
  String commonDays(int count) {
    return '$count दिन';
  }

  @override
  String get homeAllRegions => 'सबै';
}
