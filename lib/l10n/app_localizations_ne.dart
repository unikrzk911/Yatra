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

  @override
  String get commonName => 'नाम';

  @override
  String get commonPhone => 'फोन';

  @override
  String get commonCancel => 'रद्द गर्नुहोस्';

  @override
  String get commonNotSet => 'सेट गरिएको छैन';

  @override
  String get profileLogOut => 'लग आउट';

  @override
  String get commonEmergencyContact => 'आपतकालीन सम्पर्क';

  @override
  String get profileLoadFailed => 'तपाईंको प्रोफाइल लोड गर्न सकिएन।';

  @override
  String get profileEdit => 'प्रोफाइल सम्पादन';

  @override
  String get profileUpdated => 'प्रोफाइल अद्यावधिक भयो।';

  @override
  String get profileUpdateFailed =>
      'प्रोफाइल अद्यावधिक गर्न सकिएन। कृपया फेरि प्रयास गर्नुहोस्।';

  @override
  String get profileContactUpdated => 'आपतकालीन सम्पर्क अद्यावधिक भयो।';

  @override
  String get profileContactUpdateFailed =>
      'आपतकालीन सम्पर्क अद्यावधिक गर्न सकिएन। कृपया फेरि प्रयास गर्नुहोस्।';

  @override
  String get profileLanguageSaveFailed => 'भाषा रोजाइ सुरक्षित गर्न सकिएन।';

  @override
  String get profileLogOutTitle => 'लग आउट गर्ने?';

  @override
  String get profileLogOutConfirm => 'के तपाईं पक्का लग आउट गर्न चाहनुहुन्छ?';

  @override
  String get profilePersonalInfo => 'व्यक्तिगत जानकारी';

  @override
  String get profilePersonalInfoHint =>
      'तपाईंको खाताको जानकारी यात्रा प्रोफाइलमा सुरक्षित हुन्छ।';

  @override
  String get profileTravelPreferences => 'यात्रा रोजाइहरू';

  @override
  String get commonTouristType => 'पर्यटक प्रकार';

  @override
  String get profileNotSetYet => 'अहिलेसम्म सेट गरिएको छैन';

  @override
  String get profileNote => 'नोट';

  @override
  String get profileTouristTypeNote =>
      'तपाईंको पूर्वनिर्धारित पर्यटक प्रकारले मूल्य निर्धारणमा मद्दत गर्छ। हरेक योजनाबद्ध यात्राले आफ्नै पर्यटक प्रकार राख्छ।';

  @override
  String get profileContactHint => 'तपाईंको SOS सन्देशमा समावेश हुन्छ।';

  @override
  String get profileNoContact =>
      'कुनै आपतकालीन सम्पर्क सुरक्षित छैन। SOS मा समावेश गर्न एउटा थप्नुहोस्।';

  @override
  String get profileEditContact => 'आपतकालीन सम्पर्क सम्पादन';

  @override
  String get profileLanguage => 'भाषा';

  @override
  String get profileLanguageHint =>
      'एपको भाषा छान्नुहोस्। केही यात्रा विवरणहरू अझै अंग्रेजीमा देखिन्छन्।';

  @override
  String get profileYourStuff => 'तपाईंका सामग्री';

  @override
  String get profileAdmin => 'प्रशासक';

  @override
  String get profileAdminHint => 'भूमिका-सुरक्षित प्रशासक ड्यासबोर्ड';

  @override
  String get profileAccount => 'खाता';

  @override
  String get profileSignOutHint => 'यो उपकरणमा यात्राबाट साइन आउट गर्नुहोस्।';

  @override
  String get profileDefaultName => 'यात्रा यात्री';

  @override
  String get commonSave => 'सुरक्षित गर्नुहोस्';

  @override
  String get sosPolice => 'प्रहरी';

  @override
  String get sosFire => 'दमकल';

  @override
  String get sosAmbulance => 'एम्बुलेन्स';

  @override
  String get sosTouristPolice => 'पर्यटक प्रहरी';

  @override
  String get sosProfileLoadFailed =>
      'सुरक्षित प्रोफाइल जानकारी लोड हुन सकेन। तपाईं अझै आफ्नो हालको स्थान साझा गर्न सक्नुहुन्छ।';

  @override
  String get sosLocationFailed =>
      'तपाईंको स्थान पढ्न सकिएन। स्थान अनुमति जाँच गरी फेरि प्रयास गर्नुहोस्।';

  @override
  String get sosIntro =>
      'SOS ले केही पनि आफैं पठाउँदैन। तलको स्थान र आपतकालीन सम्पर्क सन्देश तपाईं आफैं हेरेर साझा गर्नुहुन्छ।';

  @override
  String get sosEmergencyNumbers => 'आपतकालीन नम्बरहरू';

  @override
  String get sosCurrentLocation => 'हालको स्थान';

  @override
  String get sosLocationNotAllowed =>
      'स्थान पहुँच अनुमति छैन। SOS ले तपाईं कहाँ हुनुहुन्छ भनी देखाउन यात्रालाई स्थान अनुमति दिनुहोस्।';

  @override
  String get sosOpenSettings => 'स्थान सेटिङ खोल्नुहोस्';

  @override
  String get sosShare => 'SOS सन्देश साझा गर्नुहोस्';

  @override
  String get sosOpenMaps => 'मेरो स्थान गुगल नक्सामा खोल्नुहोस्';

  @override
  String get sosLoadingContact => 'आपतकालीन सम्पर्क लोड हुँदैछ…';

  @override
  String get sosContactInProfile =>
      'तपाईं प्रोफाइलमा आपतकालीन सम्पर्क थप्न वा परिवर्तन गर्न सक्नुहुन्छ।';

  @override
  String get sosNoContact => 'अहिलेसम्म कुनै आपतकालीन सम्पर्क सुरक्षित छैन।';

  @override
  String get sosNoContactHint =>
      'SOS सन्देशमा समावेश गर्न प्रोफाइलमा एउटा थप्नुहोस्।';

  @override
  String sosCall(String name) {
    return '$name लाई फोन गर्नुहोस्';
  }

  @override
  String get sosLocating => 'तपाईंको स्थान खोज्दै…';

  @override
  String get sosNoLocationAccess => 'स्थान पहुँच छैन।';

  @override
  String get sosLocationApprox =>
      'तपाईंको ठ्याक्कै स्थान पत्ता लागेन। सन्देशमा यो उल्लेख हुनेछ र साझा गर्न अझै मिल्छ।';

  @override
  String get sosLocated =>
      'स्थान भेटियो। तपाईंको SOS सन्देशमा गुगल नक्साको पिन समावेश छ।';

  @override
  String sosDialFailed(String number) {
    return 'डायलर खोल्न सकिएन। $number मा डायल गर्नुहोस्।';
  }

  @override
  String get offlineIntro =>
      'यी सुविधाहरू अफलाइन-सिंक चरणमा आउँदैछन्। यो स्क्रिन आगामी योजनाको झलक हो।';

  @override
  String get offlineComing => 'अफलाइन सिंकसँगै आउँदैछ';

  @override
  String get offlineMaps => 'अफलाइन गुगल नक्सा';

  @override
  String get offlineMapsHint =>
      'आपतकाल वा दुर्गम क्षेत्रमा इन्टरनेट बिना पनि चलोस् भनी आफ्नो गन्तव्यको गुगल नक्सा क्षेत्र डाउनलोड गर्नुहोस्।';

  @override
  String get offlineComingSoon => 'छिट्टै आउँदैछ';

  @override
  String get offlineSavedPlans => 'सुरक्षित यात्रा योजनाहरू';

  @override
  String get offlineSavedPlansHint =>
      'डाटा बिना पनि आफ्ना यात्रा योजनाहरू पढ्न मिल्ने बनाउनुहोस् — मार्ग, बिसौनी, खर्च र बुकिङको अवस्था।';

  @override
  String get offlineSos => 'अफलाइन SOS डाटा';

  @override
  String get offlineSosHint =>
      'अन्तिम ज्ञात स्थान र आपतकालीन सम्पर्क सुरक्षित राख्नुहोस्, ताकि इन्टरनेट बिना पनि SOS सहायता उपलब्ध होस्।';

  @override
  String get offlineWorksToday => 'आज के चल्छ';

  @override
  String get offlineWorksMaps =>
      'तपाईंले थिचेको यात्रा खण्डका लागि गुगल नक्सा लिङ्क खुल्छ।';

  @override
  String get offlineWorksView =>
      'यात्रा योजना र बुकिङ विवरण दुवैबाट गुगल नक्सामा हेर्न सकिन्छ।';

  @override
  String get offlineWorksRoute => 'मार्ग अफलाइन बनाइन्छ, इन्टरनेट चाहिँदैन।';

  @override
  String get commonTryAgain => 'फेरि प्रयास गर्नुहोस्';

  @override
  String get bookingsLoadFailed =>
      'तपाईंका बुकिङहरू लोड गर्न सकिएन। कृपया फेरि प्रयास गर्नुहोस्।';

  @override
  String bookingsCount(int count) {
    return '$count बुकिङ';
  }

  @override
  String commonTravelers(int count) {
    return '$count यात्री';
  }

  @override
  String get bookingUnavailable => 'यो बुकिङ अब उपलब्ध छैन।';

  @override
  String get bookingLoadFailed =>
      'यो बुकिङ लोड गर्न सकिएन। कृपया फेरि प्रयास गर्नुहोस्।';

  @override
  String get bookingCancelFailed =>
      'यो बुकिङ अनुरोध रद्द गर्न सकिएन। कृपया फेरि प्रयास गर्नुहोस्।';

  @override
  String get commonActionUnavailable => 'यो उपकरणमा यो काम खोल्न सकिएन।';

  @override
  String get bookingCancelTitle => 'बुकिङ अनुरोध रद्द गर्ने?';

  @override
  String get bookingCancelBody =>
      'तपाईंको बाँकी बुकिङ अनुरोध रद्द हुनेछ। बुकिङ तपाईंको इतिहासमा रहनेछ।';

  @override
  String get bookingKeep => 'बुकिङ राख्नुहोस्';

  @override
  String get bookingCancel => 'बुकिङ रद्द गर्नुहोस्';

  @override
  String get bookingCancelled => 'बुकिङ अनुरोध रद्द भयो।';

  @override
  String bookingReference(String code) {
    return 'बुकिङ सन्दर्भ: $code';
  }

  @override
  String get bookingTripSummary => 'यात्रा सारांश';

  @override
  String get commonDestination => 'गन्तव्य';

  @override
  String get commonPackage => 'प्याकेज';

  @override
  String get commonTripDates => 'यात्रा मितिहरू';

  @override
  String get commonTripType => 'यात्रा प्रकार';

  @override
  String get commonDuration => 'अवधि';

  @override
  String get commonTravelType => 'यात्रा शैली';

  @override
  String get commonTravelersLabel => 'यात्रीहरू';

  @override
  String get commonAdults => 'वयस्कहरू';

  @override
  String get commonChildren => 'बालबालिका';

  @override
  String get commonEstimatedCost => 'अनुमानित यात्रा खर्च';

  @override
  String get commonTripRoute => 'यात्रा मार्ग';

  @override
  String get commonGoing => 'जाँदा';

  @override
  String get commonComingBack => 'फर्कंदा';

  @override
  String get commonItinerary => 'यात्रा तालिका';

  @override
  String bookingDaySummary(int day, String items) {
    return 'दिन $day — $items';
  }

  @override
  String get commonLocalExplorationNote =>
      'स्थानीय भ्रमण: रुट बिल्डरमा छानेको यातायात प्रयोग गर्नुहोस्।';

  @override
  String get bookingStatusPending => 'बाँकी';

  @override
  String get bookingStatusConfirmed => 'पुष्टि भयो';

  @override
  String get bookingStatusCancelled => 'रद्द भयो';

  @override
  String get bookingStatusCompleted => 'सम्पन्न';

  @override
  String get reviewSubmitFailed =>
      'बुकिङ अनुरोध पठाउन सकिएन। कृपया इन्टरनेट जडान जाँच गरी फेरि प्रयास गर्नुहोस्।';

  @override
  String get reviewSubmitted => 'बुकिङ अनुरोध पठाइयो।';

  @override
  String reviewSubmittedBody(String status) {
    return 'अवस्था: $status\n\nबुकिङ समीक्षा भएपछि ट्राभल कोर्डिनेटर तोकिनेछ।';
  }

  @override
  String get reviewViewBooking => 'बुकिङ हेर्नुहोस्';

  @override
  String get reviewTitle => 'आफ्नो यात्रा समीक्षा गर्नुहोस्';

  @override
  String get reviewSubtitle =>
      'यात्रा बुकिङ अनुरोध पठाउनुअघि तलका विवरणहरू पुष्टि गर्नुहोस्।';

  @override
  String get reviewTravelerCount => 'यात्री संख्या';

  @override
  String get reviewEstimateNote =>
      'यो तपाईंले योजना गरेको यात्रामा आधारित अनुमान हो। बुकिङ अनुरोध पठाउँदा कुनै भुक्तानी लिइँदैन।';

  @override
  String get commonTransport => 'यातायात';

  @override
  String get commonStay => 'बसाइ';

  @override
  String get commonActivities => 'गतिविधिहरू';

  @override
  String get reviewSelectedItinerary => 'छानिएको यात्रा तालिका';

  @override
  String get reviewSubmit => 'बुकिङ अनुरोध पठाउनुहोस्';

  @override
  String get commonRestDay => 'आराम / खाली समय';

  @override
  String get datesSelect => 'मिति छान्नुहोस्';

  @override
  String get datesTouristTypeMissing =>
      'तपाईंको पर्यटक प्रकार सेट गरिएको छैन। खाता सेटअप पूरा गर्न कृपया फेरि लगइन गर्नुहोस्।';

  @override
  String get datesProfileLoadFailed =>
      'तपाईंको प्रोफाइल लोड गर्न सकिएन। कृपया फेरि प्रयास गर्नुहोस्।';

  @override
  String get datesTitle => 'यात्रा मितिहरू';

  @override
  String get datesQuestion => 'तपाईं कहिले यात्रा गर्दै हुनुहुन्छ?';

  @override
  String get datesHint => 'प्रस्थान र फर्कने मिति छान्नुहोस्।';

  @override
  String get datesDepartureDate => 'प्रस्थान मिति';

  @override
  String get datesDeparture => 'प्रस्थान';

  @override
  String get datesReturnDate => 'फर्कने मिति';

  @override
  String get datesReturn => 'फर्कने';

  @override
  String datesTripDuration(int count) {
    return 'यात्रा अवधि: $count दिन';
  }

  @override
  String get datesSelectReturn => 'अब फर्कने मिति छान्नुहोस्।';

  @override
  String get groupTitle => 'यात्रा समूह';

  @override
  String get groupQuestion => 'तपाईं कसरी यात्रा गर्दै हुनुहुन्छ?';

  @override
  String get groupHint => 'तपाईं कोसँग यात्रा गर्दै हुनुहुन्छ, बताउनुहोस्।';

  @override
  String get travelTypeSolo => 'एक्लै';

  @override
  String get groupSoloHint => 'म एक्लै यात्रा गर्दैछु';

  @override
  String get travelTypeGroup => 'समूह';

  @override
  String get groupGroupHint => 'म अरूसँग यात्रा गर्दैछु';

  @override
  String get groupWho => 'को-को यात्रा गर्दै हुनुहुन्छ?';

  @override
  String get groupAdultsHint => '१८ वर्ष वा माथि';

  @override
  String get groupChildrenHint => '१८ वर्षमुनि';

  @override
  String get ageUnder18 => '१८ मुनि';

  @override
  String get ageTitle => 'यात्रीहरूको उमेर';

  @override
  String get ageQuestionSolo => 'तपाईंको उमेर कति हो?';

  @override
  String get ageQuestionGroup => 'यात्रीहरूको उमेर कति हो?';

  @override
  String get ageHintSolo =>
      'तपाईंको उमेरले यात्रालाई उपयुक्त यात्रा गति र अनुभव सुझाउन मद्दत गर्छ।';

  @override
  String get ageHintGroup =>
      'सबै यात्रीहरूको उमेरले यात्रालाई पूरै समूहका लागि उपयुक्त गति र अवधि निकाल्न मद्दत गर्छ।';

  @override
  String get ageYourAge => 'तपाईंको उमेर';

  @override
  String ageAdultN(int n) {
    return 'वयस्क $n';
  }

  @override
  String ageChildN(int n) {
    return 'बालबालिका $n';
  }

  @override
  String get ageEnterAdult => 'वयस्कको उमेर लेख्नुहोस्';

  @override
  String get ageEnterChild => 'बच्चाको उमेर लेख्नुहोस्';

  @override
  String get ageAdultInvalid => 'वयस्क १८ वर्ष वा माथिको हुनुपर्छ';

  @override
  String get ageChildInvalid => 'बच्चाको उमेर १–१७ हुनुपर्छ';

  @override
  String ageGroup(String group) {
    return 'उमेर समूह: $group';
  }

  @override
  String get touristTypeAsQuestion => 'तपाईं कुन रूपमा यात्रा गर्दै हुनुहुन्छ?';

  @override
  String get touristTypeAsHint =>
      'तपाईंको यात्रालाई सबैभन्दा राम्रोसँग जनाउने विकल्प छान्नुहोस्।';

  @override
  String get touristTypeDomesticLong =>
      'म आन्तरिक पर्यटकका रूपमा नेपालभित्र यात्रा गर्दैछु।';

  @override
  String get budgetNotProvided => 'दिइएको छैन';

  @override
  String budgetYears(int age) {
    return '$age वर्ष';
  }

  @override
  String get budgetTitle => 'यात्रा बजेट';

  @override
  String get budgetQuestion => 'तपाईंको यात्रा बजेट कति हो?';

  @override
  String get budgetHint =>
      'यो यात्रामा तपाईं सहज रूपमा खर्च गर्न सक्ने कुल रकम लेख्नुहोस्।';

  @override
  String get budgetCurrency => 'मुद्रा';

  @override
  String get budgetCurrencyNpr => 'NPR - नेपाली रुपैयाँ';

  @override
  String get budgetCurrencyUsd => 'USD - अमेरिकी डलर';

  @override
  String get budgetCurrencyInr => 'INR - भारतीय रुपैयाँ';

  @override
  String get budgetCurrencyEur => 'EUR - युरो';

  @override
  String get budgetCurrencyGbp => 'GBP - ब्रिटिश पाउन्ड';

  @override
  String get budgetDomesticNpr =>
      'आन्तरिक पर्यटकले NPR मा योजना र भुक्तानी गर्छन्।';

  @override
  String get budgetTotal => 'कुल बजेट';

  @override
  String get budgetEnterTotal => 'आफ्नो कुल बजेट लेख्नुहोस्';

  @override
  String get budgetInvalid => 'मान्य बजेट रकम लेख्नुहोस्';

  @override
  String get budgetTripProfile => 'यात्रा प्रोफाइल';

  @override
  String get budgetTouristType => 'पर्यटक प्रकार';

  @override
  String get budgetAge => 'उमेर';

  @override
  String get budgetTravellerAges => 'यात्रीहरूको उमेर';

  @override
  String get budgetTravelType => 'यात्रा शैली';

  @override
  String get budgetTravellers => 'यात्रीहरू';

  @override
  String budgetPackageEstimate(String title, String total, String price) {
    return '$title को अनुमानित कुल: $total (प्याकेज NPR $price + यातायात + गतिविधि)।';
  }

  @override
  String get destTitle => 'गन्तव्य छान्नुहोस्';

  @override
  String get destHeading => 'आफ्नो गन्तव्य छान्नुहोस्';

  @override
  String get destHint =>
      'नेपालमा कहाँ घुम्न चाहनुहुन्छ? गन्तव्य छान्नुहोस्, बाँकी यात्रा हामी त्यसैअनुसार मिलाउँछौं।';

  @override
  String get destPopular => 'लोकप्रिय गन्तव्यहरू';

  @override
  String get destTapHint => 'छान्न गन्तव्यमा थिच्नुहोस्।';

  @override
  String get destNone => 'अहिलेसम्म कुनै गन्तव्य उपलब्ध छैन।';

  @override
  String destEstimate(String total) {
    return 'यो यात्राको अनुमानित कुल: $total।';
  }

  @override
  String get destIncreaseBudget =>
      'माथि बजेट बढाउनुहोस् वा छोटो यात्रा छान्नुहोस्।';

  @override
  String get commonTransportation => 'यातायात';

  @override
  String get commonContinueToRoute => 'रुट बिल्डरमा जानुहोस्';

  @override
  String get transportHint =>
      'यात्राको योजनाका लागि छानिएको गन्तव्यमा उपलब्ध यातायात विकल्पहरूबाट छान्नुहोस्।';

  @override
  String get transportOptions => 'उपलब्ध विकल्पहरू';

  @override
  String get transportOptionsHint => 'छान्न विकल्पमा थिच्नुहोस्।';

  @override
  String get transportNone =>
      'यो गन्तव्यका लागि अहिलेसम्म कुनै यातायात विकल्प उपलब्ध छैन।';

  @override
  String get transportAvailable => 'उपलब्ध';

  @override
  String get seasonSpring => 'वसन्त';

  @override
  String get seasonMonsoon => 'वर्षा';

  @override
  String get seasonAutumn => 'शरद';

  @override
  String get seasonWinter => 'हिउँद';

  @override
  String get seasonPeak => 'मुख्य';

  @override
  String get suitabilityHigh => 'धेरै उपयुक्त';

  @override
  String get suitabilitySuitable => 'उपयुक्त';

  @override
  String get suitabilityModerate => 'केही हदसम्म उपयुक्त';

  @override
  String get suitabilityLess => 'कम उपयुक्त';

  @override
  String seasonName(String season) {
    return '$season ऋतु';
  }

  @override
  String get seasonTitle => 'यात्राको झलक';

  @override
  String get seasonHeading => 'तपाईंको यात्राको झलक';

  @override
  String get seasonIntro =>
      'तपाईंका रोजाइअनुसार यात्राले यात्रा तयार गरेको छ। मार्ग बनाउनुअघि एकपटक हेर्नुहोस्।';

  @override
  String get seasonTravelDates => 'यात्रा मितिहरू';

  @override
  String get seasonTripDuration => 'यात्रा अवधि';

  @override
  String get seasonAges => 'उमेर';

  @override
  String get seasonBudget => 'बजेट';

  @override
  String get seasonAnalysis => 'ऋतु विश्लेषण';

  @override
  String get seasonCostOverview => 'खर्चको झलक';

  @override
  String get seasonAdvisory => 'ऋतु सल्लाह';

  @override
  String get seasonEstimatedTotal => 'अनुमानित कुल';

  @override
  String seasonStayNights(int count) {
    return 'बसाइ ($count रात)';
  }

  @override
  String get seasonPricing => 'ऋतुअनुसार मूल्य';

  @override
  String seasonPricingPeak(String season) {
    return '$season ऋतु: कोठा, अनुमति पत्र र यातायात प्रायः सबैभन्दा महँगो हुन्छ। माथिको अनुमान औसत हो — वास्तविक मूल्य बढी हुन सक्छ।';
  }

  @override
  String seasonPricingOff(String season) {
    return '$season ऋतु: बसाइ र गतिविधिको मूल्य प्रायः सस्तो हुन्छ। माथिको अनुमान सन्दर्भका लागि औसत हो।';
  }

  @override
  String get seasonDates => 'मितिहरू';

  @override
  String get seasonLabel => 'ऋतु';

  @override
  String get placesSuggested => 'सुझाइएका ठाउँहरू';

  @override
  String get placesNone => 'यो गन्तव्यका लागि अहिलेसम्म कुनै ठाउँ उपलब्ध छैन।';

  @override
  String placesEntryFee(String fee) {
    return 'प्रवेश शुल्क: $fee';
  }

  @override
  String get placesFree => 'निःशुल्क';

  @override
  String placesOpeningHoursValue(String hours) {
    return 'खुल्ने समय: $hours';
  }

  @override
  String get packageAbout => 'यो यात्राबारे';

  @override
  String get packageAboutHint =>
      'यो यात्रामा के-के समावेश छ, नजिकबाट हेर्नुहोस्।';

  @override
  String get packageHighlights => 'मुख्य आकर्षण';

  @override
  String get packageIncludedPlaces => 'समावेश ठाउँहरू';

  @override
  String get packagePlacesHint => 'थप विवरण हेर्न ठाउँमा थिच्नुहोस्।';

  @override
  String get packagePlan => 'यो प्याकेजको योजना बनाउनुहोस्';

  @override
  String get packageDifficulty => 'कठिनाइ';

  @override
  String get packagePrice => 'मूल्य';

  @override
  String get packageDomesticPrice => 'आन्तरिक मूल्य';

  @override
  String get packageInternationalPrice => 'अन्तर्राष्ट्रिय मूल्य';

  @override
  String get placeAbout => 'यो ठाउँबारे';

  @override
  String get placeVisitorInfo => 'आगन्तुक जानकारी';

  @override
  String get placeOpeningHours => 'खुल्ने समय';

  @override
  String get placeHowToGet => 'त्यहाँ कसरी पुग्ने';

  @override
  String get placeRecommendedTrip => 'सिफारिस गरिएको यात्रा';

  @override
  String get placeEntryFee => 'प्रवेश शुल्क';

  @override
  String get placeEntryFeeDomestic => 'प्रवेश शुल्क (आन्तरिक)';

  @override
  String get placeEntryFeeInternational => 'प्रवेश शुल्क (अन्तर्राष्ट्रिय)';

  @override
  String get boardLocalKathmandu =>
      'अर्को सहर नगई काठमाडौं र नजिकका काठमाडौं उपत्यकाका आकर्षणहरू घुम्नुहोस्।';

  @override
  String get boardLocalPokhara =>
      'अर्को सहर नगई पोखरा र नजिकका आकर्षणहरू घुम्नुहोस्।';

  @override
  String get boardLocalChitwan =>
      'अर्को सहर नगई चितवन र नजिकका आकर्षणहरू घुम्नुहोस्।';

  @override
  String get boardLocalGeneric =>
      'अर्को गन्तव्य नगई स्थानीय आकर्षणहरू घुम्नुहोस्।';

  @override
  String get boardPlacesKathmandu =>
      'काठमाडौं दरबार क्षेत्र, स्वयम्भूनाथ, पशुपतिनाथ, बौद्धनाथ र अन्य।';

  @override
  String get boardPlacesPokhara =>
      'फेवा ताल, डेभिस फल्स, विश्व शान्ति स्तूप, सराङकोट र अन्य।';

  @override
  String get boardPlacesChitwan =>
      'चितवन राष्ट्रिय निकुञ्ज, सौराहा, राप्ती नदी, थारू संस्कृति र अन्य।';

  @override
  String get boardPlacesGeneric =>
      'सिफारिस गरिएका स्थानीय आकर्षणहरू घुम्नुहोस्।';

  @override
  String get boardTripTypeHint => 'जाने र फर्कने तरिका छान्नुहोस्।';

  @override
  String get boardOneWay => 'एकतर्फी';

  @override
  String get boardOneWayHint => 'गन्तव्यसम्म मात्र यात्रा';

  @override
  String get boardRoundTrip => 'दोहोरो यात्रा';

  @override
  String get boardRoundTripHint => 'फर्कने यात्राको योजना पनि बनाउनुहोस्';

  @override
  String get boardAutoReturn => 'स्वचालित फिर्ती';

  @override
  String get boardCustomReturn => 'आफ्नै फिर्ती';

  @override
  String get boardAutoReturnHint => 'जाने बाटो उल्टो गरेर फर्कनुहोस्।';

  @override
  String get boardCustomReturnHint =>
      'फर्कने बाटोमा घुम्न फरक ठाउँहरू छान्नुहोस्।';

  @override
  String get boardAutoReturnNote =>
      'स्वचालित फिर्तीले जाने बाटोलाई उल्टो प्रयोग गर्छ।';

  @override
  String get boardCustomReturnTitle => 'आफ्नै फिर्ती यात्रा';

  @override
  String get boardUseAutomatic => 'स्वचालित प्रयोग गर्नुहोस्';

  @override
  String boardReturningFrom(String dest) {
    return 'यहाँबाट फर्कँदै: $dest';
  }

  @override
  String boardReturningTo(String place) {
    return 'यहाँ फर्कँदै: $place';
  }

  @override
  String boardCurrentLocation(String place) {
    return 'हालको स्थान: $place';
  }

  @override
  String get boardWhereNext => 'अब कहाँ जान चाहनुहुन्छ?';

  @override
  String get boardChooseReturnNext => 'फर्कने अर्को गन्तव्य छान्नुहोस्';

  @override
  String get boardHowTravel => 'कसरी यात्रा गर्नुहुन्छ?';

  @override
  String get boardChooseTransport => 'यातायात छान्नुहोस्';

  @override
  String get boardAddReturn => 'फिर्ती यात्रामा थप्नुहोस्';

  @override
  String boardContinueReturn(String place) {
    return '$place नपुगुन्जेल फिर्ती यात्राको योजना जारी राख्नुहोस्।';
  }

  @override
  String get boardYourReturn => 'तपाईंको फिर्ती यात्रा';

  @override
  String boardLegStay(String transport, int count) {
    return '$transport • बसाइ: $count दिन';
  }

  @override
  String get boardRemove => 'हटाउनुहोस्';

  @override
  String boardTooShort(int minimum, int days) {
    return 'यो योजनाका लागि कम्तीमा $minimum दिन चाहिन्छ, तर छानिएका मितिले $days दिन मात्र दिन्छन्।';
  }

  @override
  String get boardHowExplore => 'स्थानीय रूपमा कसरी घुम्नुहुन्छ?';

  @override
  String get boardHowExploreHint =>
      'सिफारिस गरिएका स्थानीय आकर्षणहरूबीच कसरी यात्रा गर्ने, छान्नुहोस्।';

  @override
  String boardLocalTransport(String mode) {
    return 'स्थानीय यातायात: $mode';
  }

  @override
  String get boardFrom => 'देखि';

  @override
  String get boardTo => 'सम्म';

  @override
  String boardTransportLeg(String from, String to) {
    return 'यातायात: $from → $to';
  }

  @override
  String boardSelected(String value) {
    return 'छानिएको: $value';
  }

  @override
  String boardExploreLocally(String place) {
    return '$place स्थानीय रूपमा घुम्नुहोस्';
  }

  @override
  String get boardLocalSelected => 'स्थानीय भ्रमण छानियो';

  @override
  String boardLocalSelectedHint(String place) {
    return 'स्थानीय भ्रमण छानियो। $place भित्र कसरी घुम्ने, छान्नुहोस्।';
  }

  @override
  String get boardTravelInstead => 'बरु अर्को ठाउँबाट यात्रा गर्नुहोस्';

  @override
  String get boardSelectStart => 'सुरुवात छान्नुहोस्';

  @override
  String get boardBoardingPoint => 'यात्रा सुरु हुने ठाउँ';

  @override
  String get boardWhereBegin => 'तपाईंको यात्रा कहाँबाट सुरु हुन्छ?';

  @override
  String get boardChooseStart => 'कहाँबाट सुरु गर्ने, छान्नुहोस्';

  @override
  String get boardStartHint =>
      'सुरु हुने ठाउँ छान्नुहोस्, अनि एक-एक खण्ड गर्दै यात्रा बनाउनुहोस्।';

  @override
  String get boardChangeRoute => 'मार्ग परिवर्तन गर्नुहोस्';

  @override
  String get boardChooseTransportTitle => 'यातायात छान्नुहोस्';

  @override
  String get boardChooseYourTransport => 'आफ्नो यातायात छान्नुहोस्';

  @override
  String boardExploringLocally(String place) {
    return 'तपाईं $place स्थानीय रूपमा घुम्दै हुनुहुन्छ।';
  }

  @override
  String boardBuildRoute(String dest) {
    return '$dest सम्मको मार्ग बनाउनुहोस् र कसरी पुग्ने छान्नुहोस् — हरेक खण्ड, आफ्नै तरिकाले।';
  }

  @override
  String get boardLocalOrTravel =>
      'स्थानीय भ्रमण छान्नुहोस् वा अर्को ठाउँबाट यहाँ यात्रा गर्नुहोस्।';

  @override
  String get boardOr => 'वा';

  @override
  String boardFromTo(String from, String dest) {
    return '$from देखि $dest सम्म।';
  }

  @override
  String get boardNextStop => 'अर्को बिसौनी';

  @override
  String get boardChooseNext => 'अर्को ठाउँ छान्नुहोस्';

  @override
  String get boardAddLeg => 'मार्ग खण्ड थप्नुहोस्';

  @override
  String get boardRemoveLeg => 'अन्तिम खण्ड हटाउनुहोस्';

  @override
  String get boardStayDays => 'बसाइ / भ्रमण दिन';

  @override
  String get boardStayDaysHint => 'मार्गका हरेक ठाउँमा कति दिन बस्नुहुन्छ?';

  @override
  String get boardReturnJourney => 'फिर्ती यात्रा';

  @override
  String boardReturnRoute(String dest, String place) {
    return '$dest → $place।';
  }

  @override
  String boardLocalReady(String place, String mode) {
    return '$place को स्थानीय भ्रमण तयार छ। तपाईं $mode बाट घुम्नुहुनेछ।';
  }

  @override
  String boardReached(String dest) {
    return 'तपाईं $dest पुग्नुभयो।';
  }

  @override
  String get boardReturnComplete => 'फिर्ती यात्रा पूरा भयो।';

  @override
  String boardExplorationDays(int count) {
    return '$count दिन भ्रमण';
  }

  @override
  String get boardCostSummary => 'मार्ग खर्च सारांश';

  @override
  String get boardTransportTotal => 'यातायात कुल';

  @override
  String get boardTripTotal => 'अनुमानित यात्रा कुल';

  @override
  String get boardYourBudget => 'तपाईंको बजेट';

  @override
  String get recNoAttractions => 'थप्न कुनै आकर्षण उपलब्ध छैन।';

  @override
  String get recAddAttractionTitle => 'आकर्षण थप्नुहोस्';

  @override
  String get recEditPlanTitle => 'यात्रा योजना सम्पादन गर्ने?';

  @override
  String get recEditPlanBody =>
      'तपाईं योजना स्क्रिनमा फर्कनुहुनेछ। यो यात्राका लागि गरिएका परिवर्तनहरू सुरक्षित रहन्छन्।';

  @override
  String get recStay => 'यहीँ बस्नुहोस्';

  @override
  String get recEditPlan => 'यात्रा योजना सम्पादन';

  @override
  String get recYourJourney => 'तपाईंको यात्रा';

  @override
  String get recRecommendedJourney => 'तपाईंका लागि सिफारिस गरिएको यात्रा';

  @override
  String get recIntro =>
      'यो यात्रा तालिका तपाईंका रोजाइ — गन्तव्य, मिति, बजेट र यात्रा शैली — अनुसार बनाइएको हो।';

  @override
  String get recOverallSuitability => 'समग्र यात्रा उपयुक्तता';

  @override
  String get recSuitabilityHint =>
      'यो यात्रा तपाईंका रोजाइसँग कति मिल्छ भन्ने सारांश।';

  @override
  String get recBudgetWarning => 'बजेट चेतावनी';

  @override
  String get recBudgetCheck => 'बजेट जाँच';

  @override
  String get recSuitability => 'उपयुक्तता';

  @override
  String get recTravelRoute => 'तपाईंको यात्रा मार्ग';

  @override
  String recLocalExplorationIn(String dest) {
    return '$dest मा स्थानीय भ्रमण';
  }

  @override
  String recAlreadyThere(String dest) {
    return 'तपाईं पहिल्यै $dest मा हुनुहुन्छ — सहरबीचको यातायात बिना नै स्थानीय क्षेत्र घुम्दै।';
  }

  @override
  String recStopsIn(String places) {
    return 'सिफारिसमा यी ठाउँहरूमा बिसौनी समावेश छन्: $places';
  }

  @override
  String get recSelectedDuration => 'छानिएको अवधि';

  @override
  String get recRecommendedDuration => 'सिफारिस गरिएको यात्रा अवधि';

  @override
  String get recRemainingDays => 'बाँकी दिनहरूमा के गर्ने?';

  @override
  String get recMoreDestinations => 'थप गन्तव्य सुझावहरू';

  @override
  String get recDayByDay => 'तपाईंको दिनदिनको योजना';

  @override
  String get recDayByDayHint => 'यात्रा र घुमघामको दिनदिनको विवरण।';

  @override
  String get recEditItinerary => 'यात्रा तालिका सम्पादन';

  @override
  String get recNoRoutePlan => 'अहिले कुनै मार्ग योजना उपलब्ध छैन।';

  @override
  String get recWhyThisTrip => 'यो यात्रा किन?';

  @override
  String get recPlacesToVisit => 'तपाईंले घुम्न सक्ने ठाउँहरू';

  @override
  String get recPlacesHint =>
      'यात्राका क्रममा तपाईंले घुम्न सक्ने केही ठाउँहरू।';

  @override
  String get recNoAttractionData => 'अहिले कुनै आकर्षणको जानकारी उपलब्ध छैन।';

  @override
  String get recDetailsUnavailable => 'विवरण उपलब्ध छैन';

  @override
  String get recPlanAnother => 'अर्को यात्राको योजना बनाउनुहोस्';

  @override
  String get recCostHint => 'बुकिङ अनुरोध पठाउनुअघि खर्च हेर्नुहोस्।';

  @override
  String get recAccommodation => 'बास';

  @override
  String get recEstimateNote =>
      'यो अनुमान हो, भुक्तानी होइन। बुकिङ अनुरोध पठाउँदा तपाईंसँग कुनै शुल्क लिइँदैन।';

  @override
  String get recBook => 'यो यात्रा तालिका बुक गर्नुहोस्';

  @override
  String recDayN(int day) {
    return 'दिन $day';
  }

  @override
  String get recMoveUp => 'माथि सार्नुहोस्';

  @override
  String get recMoveDown => 'तल सार्नुहोस्';

  @override
  String get recEditText => 'शीर्षक / नोट सम्पादन';

  @override
  String get recAddActivity => 'गतिविधि थप्नुहोस्';

  @override
  String get recAddAttraction => 'आकर्षण थप्नुहोस्';

  @override
  String get recEditingMode => 'सम्पादन मोड';

  @override
  String get recEditingHint =>
      'हरेक दिनको तालिका मिलाउनुहोस्, गतिविधि थप्नुहोस् वा हटाउनुहोस्, र शीर्षक वा नोट सम्पादन गर्नुहोस्। यात्रा खण्डहरू योजनाअनुसार नै रहन्छन् र यहाँ परिवर्तन गर्न मिल्दैन।';

  @override
  String get recSaveChanges => 'परिवर्तन सुरक्षित गर्नुहोस्';

  @override
  String get recReset => 'सिफारिसमा फर्काउनुहोस्';

  @override
  String recTravelLeg(String from, String to) {
    return 'यात्रा · $from → $to';
  }

  @override
  String get recViewInMaps => 'गुगल नक्सामा हेर्नुहोस्';

  @override
  String get recEditItem => 'यात्रा तालिकाको वस्तु सम्पादन';

  @override
  String get recItemTitle => 'शीर्षक';

  @override
  String get recItemNote => 'नोट (वैकल्पिक)';

  @override
  String tripStartsIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिनपछि सुरु हुन्छ',
      one: 'भोलि सुरु हुन्छ',
    );
    return '$_temp0';
  }

  @override
  String tripDayOf(int day, int total, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left दिन बाँकी',
      zero: 'अन्तिम दिन',
    );
    return '$total मध्ये दिन $day · $_temp0';
  }

  @override
  String get tripCompleted => 'यात्रा सम्पन्न भयो';

  @override
  String get hazardTitle => 'यात्रा सूचनाहरू';

  @override
  String get hazardAvoid => 'यो क्षेत्रमा नजानुहोस्';

  @override
  String get hazardOpenMap => 'नक्सामा खोल्नुहोस्';

  @override
  String get hazardLandslide => 'पहिरो';

  @override
  String get hazardFlood => 'बाढी';

  @override
  String get hazardRoadBlock => 'सडक अवरुद्ध';

  @override
  String get hazardOther => 'विपद्';

  @override
  String get offlineMapsReady =>
      'अफलाइन प्रयोगका लागि नक्सा सुरक्षित गर्नुहोस्';

  @override
  String get offlineMapsIntro =>
      'यात्राअघि वाइफाइमा यो गर्नुहोस्। गुगल नक्साले क्षेत्र तपाईंको फोनमै राख्छ, ताकि पहाडमा इन्टरनेट बिना पनि नक्सा र बाटो देखाउँछ।';

  @override
  String get offlineMapsStep1 =>
      'तल आफ्नो गन्तव्य थिच्नुहोस्। गुगल नक्सा त्यो क्षेत्रमा खुल्छ।';

  @override
  String get offlineMapsStep2 =>
      'गुगल नक्सामा आफ्नो प्रोफाइल फोटो → Offline maps → Select your own map थिच्नुहोस्।';

  @override
  String get offlineMapsStep3 =>
      'यात्रा गर्ने क्षेत्र नीलो बाकसभित्र पारेर Download थिच्नुहोस्।';

  @override
  String get offlineMapsStep4 =>
      'सुरक्षित नक्सा करिब एक वर्षमा म्याद सकिन्छ; वाइफाइमा गुगल नक्साले अद्यावधिक गर्छ।';

  @override
  String get offlineMapsOpenFailed =>
      'गुगल नक्सा खोल्न सकिएन। प्ले स्टोरबाट इन्स्टल वा अद्यावधिक गर्नुहोस्।';
}
