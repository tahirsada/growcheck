// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'Grow Awareness';

  @override
  String get appSubtitle => 'बाल विकास जांच';

  @override
  String get chooseLanguage => 'अपनी भाषा चुनें';

  @override
  String get languageHint => 'आप इसे सेटिंग में किसी भी समय बदल सकते हैं.';

  @override
  String get continueBtn => 'जारी रखना';

  @override
  String get menu => 'मेनू';

  @override
  String get home => 'होम';

  @override
  String get history => 'इतिहास';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get aboutAutism => 'ऑटिज़्म और न्यूरोडायवर्सिटी के बारे में';

  @override
  String get language => 'भाषा';

  @override
  String get heroTitle => 'प्रारंभिक विकास और ऑटिज़्म स्क्रीनिंग';

  @override
  String get heroBody =>
      '12 महीने से 7+ वर्ष की आयु के बच्चों के माता-पिता के लिए एक सौम्य चेक-इन। अपने बच्चे के बारे में सरल प्रश्नों के उत्तर दें और स्पष्ट, दयालु मार्गदर्शन प्राप्त करें।';

  @override
  String get startScreening => 'स्क्रीनिंग शुरू करें';

  @override
  String get learnMore => 'और अधिक जानें';

  @override
  String get howItWorks => 'यह काम किस प्रकार करता है';

  @override
  String get step1 => 'हमें अपने बच्चे के बारे में बताएं';

  @override
  String get step2 => 'एक समय में एक अनुभाग के प्रश्नों के उत्तर दें';

  @override
  String get step3 => 'अपने बच्चे का परिणाम देखें और इसका क्या मतलब है';

  @override
  String get step4 => 'युक्तियाँ, अगले चरण और एक पीडीएफ रिपोर्ट प्राप्त करें';

  @override
  String get privacyTitle => 'आपकी गोपनीयता';

  @override
  String get privacyBody =>
      'स्क्रीनिंग के जवाब इसी फ़ोन पर रहते हैं और कहीं नहीं भेजे जाते। \"साथ बढ़ें\" के वीडियो सिर्फ़ चलाने पर YouTube से चलते हैं।';

  @override
  String get disclaimerTitle => 'महत्वपूर्ण';

  @override
  String get continueDraft => 'स्क्रीनिंग जारी रखें';

  @override
  String draftFor(String name) {
    return 'प्रगति पर: $name';
  }

  @override
  String startedOn(String date) {
    return 'आरंभ $date';
  }

  @override
  String get childInfoTitle => 'आपके बच्चे के बारे में';

  @override
  String get parentName => 'माता-पिता या अभिभावक का नाम';

  @override
  String get childName => 'बच्चे का नाम (वैकल्पिक)';

  @override
  String get childSex => 'बच्चे का लिंग (वैकल्पिक)';

  @override
  String get boy => 'लड़का';

  @override
  String get girl => 'लड़की';

  @override
  String get sexOther => 'अन्य';

  @override
  String get dateOfBirth => 'जन्मतिथि';

  @override
  String get day => 'दिन';

  @override
  String get month => 'महीना';

  @override
  String get year => 'वर्ष';

  @override
  String ageMonths(String months) {
    return 'आयु: $months महीने';
  }

  @override
  String ageGroupSelected(String group) {
    return 'प्रश्न सेट: $group';
  }

  @override
  String get requiredField => 'कृपया इस फ़ील्ड को भरें';

  @override
  String get chooseDob => 'कृपया जन्मतिथि चुनें';

  @override
  String get tooYoung => 'यह जांच 12 महीने से शुरू होती है.';

  @override
  String get changeGroup => 'प्रश्न सेट बदलें';

  @override
  String get next => 'अगला';

  @override
  String get back => 'पीछे';

  @override
  String get finish => 'परिणाम देखें';

  @override
  String sectionOf(String current, String total) {
    return '$total की धारा $current';
  }

  @override
  String answeredCount(String answered, String total) {
    return '$total में से $answered का उत्तर दिया गया';
  }

  @override
  String questionsLeft(String count) {
    return '$count प्रश्न शेष हैं';
  }

  @override
  String get pleaseAnswerAll =>
      'जारी रखने के लिए कृपया इस अनुभाग के सभी प्रश्नों के उत्तर दें।';

  @override
  String get unanswered => 'अभी तक उत्तर नहीं दिया गया';

  @override
  String get example => 'उदाहरण';

  @override
  String get note => 'टिप्पणी';

  @override
  String get backgroundFactor => 'पृष्ठभूमि कारक';

  @override
  String get generalHealth => 'सामान्य स्वास्थ्य - ऑटिज़्म-विशिष्ट नहीं';

  @override
  String get redFlagBadge => 'महत्वपूर्ण संकेत';

  @override
  String questionOf(String current, String total) {
    return '$total का प्रश्न $current';
  }

  @override
  String get focusModeTitle => 'एक समय में एक प्रश्न';

  @override
  String get resultTitle => 'परिणाम';

  @override
  String get zoneGreen => 'हरा क्षेत्र';

  @override
  String get zoneGrey => 'ग्रे ज़ोन';

  @override
  String get zoneOrange => 'ऑरेंज जोन';

  @override
  String get zoneRed => 'खतरे वाला इलाका';

  @override
  String get autismSignsScore => 'सामाजिक एवं संचार संकेत';

  @override
  String get milestonesScore => 'मील के पत्थर';

  @override
  String get healthCheck => 'स्वास्थ्य जांच';

  @override
  String get backgroundFactors => 'पृष्ठभूमि कारक';

  @override
  String scoreOf(String score, String max) {
    return '$score में से $max';
  }

  @override
  String get lowerIsBetter => 'कम स्कोर का मतलब है देखने के लिए कम संकेत।';

  @override
  String get whyThisResult => 'ये नतीजा क्यों?';

  @override
  String reasonBase(String score, String max) {
    return 'अनुभाग बी-ई के कुल योग के आधार पर: $score का $max।';
  }

  @override
  String get reasonMilestone =>
      '3 या अधिक मील के पत्थर का उत्तर \"नहीं\" दिया गया, इसलिए परिणाम कम से कम नारंगी है।';

  @override
  String get reasonWorry =>
      'आपने कहा कि आप चिंतित हैं, इसलिए परिणाम कम से कम ग्रे है।';

  @override
  String get reasonBackground =>
      'पृष्ठभूमि कारकों ने परिणाम को ग्रे से नारंगी तक बढ़ा दिया।';

  @override
  String get reasonRegression =>
      'कौशल के नुकसान की सूचना मिली थी, इसलिए कृपया अभी डॉक्टर से मिलें।';

  @override
  String get sectionBreakdown => 'अनुभाग विखंडन';

  @override
  String sectionLabel(String id) {
    return 'धारा $id';
  }

  @override
  String get importantSigns => 'डॉक्टर से चर्चा करने के लिए महत्वपूर्ण संकेत';

  @override
  String get noRedFlags => 'कोई महत्वपूर्ण चिन्ह अंकित नहीं किये गये।';

  @override
  String get homeTips => 'आप घर पर क्या कर सकते हैं';

  @override
  String get doctorChecklist => 'आपके डॉक्टर के दौरे की तैयारी';

  @override
  String get recommendations => 'सिफारिशों';

  @override
  String get nextSteps => 'अगले कदम';

  @override
  String get rescreenTitle => 'पुन: जांच का सुझाव दिया गया';

  @override
  String rescreenGreen(String date) {
    return 'आयु के अगले चरण में, $date के आसपास फिर से जाँच करें।';
  }

  @override
  String rescreenGrey(String date) {
    return '3 महीने में दोबारा जाँच करें, लगभग $date।';
  }

  @override
  String get rescreenDoctor =>
      'अपने डॉक्टर की सलाह का पालन करें. विजिट के बाद आप दोबारा जांच कर सकते हैं.';

  @override
  String healthItemsFound(String count, String total) {
    return '$total में से $count डॉक्टर से चर्चा करने योग्य स्वास्थ्य विषय';
  }

  @override
  String get noHealthItems =>
      'कोई भी सामान्य स्वास्थ्य आइटम चिह्नित नहीं किया गया था।';

  @override
  String backgroundItemsFound(String count) {
    return '$count पृष्ठभूमि कारक चिह्नित';
  }

  @override
  String get downloadPdf => 'पीडीएफ रिपोर्ट डाउनलोड करें';

  @override
  String get share => 'शेयर करना';

  @override
  String get print => 'छाप';

  @override
  String get delete => 'मिटाना';

  @override
  String get savedToHistory => 'स्वचालित रूप से इतिहास में सहेजा गया';

  @override
  String get pdfSaved => 'रिपोर्ट सहेजी गई';

  @override
  String pdfSavedTo(String path) {
    return 'इसमें सहेजा गया: $path';
  }

  @override
  String get open => 'खुला';

  @override
  String get close => 'बंद करना';

  @override
  String get pdfFailed => 'रिपोर्ट नहीं बनाई जा सकी. कृपया पुन: प्रयास करें।';

  @override
  String get deleteConfirmTitle => 'यह परिणाम हटाएं?';

  @override
  String get deleteConfirmBody => 'इसे असंपादित नहीं किया जा सकता है।';

  @override
  String get cancel => 'रद्द करना';

  @override
  String get historyEmpty =>
      'अभी तक कोई स्क्रीनिंग नहीं. पूरी की गई स्क्रीनिंग यहां स्वचालित रूप से सहेजी जाती है।';

  @override
  String get allChildren => 'सभी बच्चे';

  @override
  String get groupByChild => 'बच्चे द्वारा समूह';

  @override
  String get progressTitle => 'समय के साथ प्रगति';

  @override
  String screeningsCount(String count) {
    return '$count स्क्रीनिंग';
  }

  @override
  String get viewProgress => 'प्रगति देखें';

  @override
  String get textSize => 'टेक्स्ट का साइज़';

  @override
  String get reduceMotion => 'मोशन घटाएं';

  @override
  String get reduceMotionHint => 'एनिमेशन और ट्रांज़िशन बंद करें.';

  @override
  String get focusMode => 'एक समय में एक प्रश्न';

  @override
  String get focusModeHint => 'प्रत्येक स्क्रीन पर एक ही प्रश्न दिखाएँ.';

  @override
  String get clearData => 'सभी सहेजे गए डेटा हटाएँ';

  @override
  String get clearDataConfirm =>
      'क्या आप इस फ़ोन से सारा इतिहास और ड्राफ्ट मिटाना चाहते हैं?';

  @override
  String get reportTitle => 'बाल विकास स्क्रीनिंग रिपोर्ट';

  @override
  String get reportDate => 'तारीख';

  @override
  String get reportChild => 'बच्चा';

  @override
  String get reportParent => 'मातापिता अभिभावक';

  @override
  String get reportAge => 'आयु';

  @override
  String get reportGroup => 'प्रश्न सेट';

  @override
  String get reportLanguage => 'भाषा';

  @override
  String get reportAnswers => 'सभी प्रश्न और उत्तर';

  @override
  String get reportQuestion => 'सवाल';

  @override
  String get reportAnswer => 'उत्तर';

  @override
  String page(String current, String total) {
    return '$total का पृष्ठ $current';
  }

  @override
  String get notProvided => 'उपलब्ध नहीं कराया';

  @override
  String get generatedBy =>
      'इस डिवाइस पर Grow Awareness द्वारा जेनरेट किया गया। निदान नहीं।';

  @override
  String get sourcesLabel => 'सूत्रों का कहना है';

  @override
  String years(String count) {
    return '$count वर्ष';
  }

  @override
  String months(String count) {
    return '$count महीने';
  }

  @override
  String get noName => 'बच्चा';

  @override
  String get reportSex => 'लिंग';

  @override
  String sectionHeading(String letter, String name) {
    return 'खंड $letter: $name';
  }

  @override
  String get onbTitle1 => 'हर पड़ाव मायने रखता है';

  @override
  String get onbBody1 => 'अपने बच्चे के विकास को अधिक भरोसे के साथ समझें।';

  @override
  String get onbTitle2 => 'अपने बच्चे को बेहतर समझें';

  @override
  String get onbBody2 =>
      'एक आसान, निर्देशित अनुभव के ज़रिए उम्र के अनुसार विकास से जुड़े सवाल देखें।';

  @override
  String get onbTitle3 => 'भरोसे के साथ अगला कदम उठाएँ';

  @override
  String get onbBody3 =>
      'समझने में आसान जाँच परिणाम पाएँ, और ज़रूरत पड़ने पर विशेषज्ञ से मदद लेने का मार्गदर्शन भी।';

  @override
  String get skip => 'छोड़ें';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get onbDisclaimer =>
      'Grow Awareness माता-पिता के लिए एक जाँच सहायक है। यह निदान नहीं करता।';

  @override
  String get guidedBy => 'विशेषज्ञों की देखरेख में विकसित';

  @override
  String get homeHeadline => 'हर पड़ाव मायने रखता है।';

  @override
  String get homeSubline => 'अपने बच्चे के विकास को एक-एक कदम समझें।';

  @override
  String get startDevScreening => 'विकास जाँच शुरू करें';

  @override
  String get ageRangeChip => '12 महीने – 7+ वर्ष';

  @override
  String get durationChip => 'लगभग 10 मिनट';

  @override
  String get privateChip => 'आपके फ़ोन पर ही रहता है';

  @override
  String get latestCheck => 'नवीनतम जाँच';

  @override
  String get viewAll => 'सभी देखें';

  @override
  String get learn => 'जानें';

  @override
  String get learnTeaserBody =>
      'ऑटिज़्म, विकास और मदद कब लें — इसके बारे में स्पष्ट और सहज जानकारी।';

  @override
  String get read => 'पढ़ें';

  @override
  String get continueWhereLeft => 'जहाँ छोड़ा था वहीं से जारी रखें';

  @override
  String get childInfoIntro =>
      'कुछ जानकारी से हम आपके बच्चे की उम्र के लिए सही सवाल चुनते हैं।';

  @override
  String get privacyShort =>
      'केवल इसी फ़ोन पर सहेजा जाता है। कुछ भी कहीं नहीं भेजा जाता।';

  @override
  String get accessibility => 'सुलभता';

  @override
  String get dataSection => 'आपका डेटा';

  @override
  String get historyEmptyTitle => 'अभी कोई जाँच नहीं';

  @override
  String get textPreview => 'टेक्स्ट ऐसा दिखेगा।';

  @override
  String get resultScale => 'परिणाम पैमाना';

  @override
  String get yourReport => 'आपकी रिपोर्ट';

  @override
  String get yourReportBody =>
      'रखने, प्रिंट करने या डॉक्टर के साथ साझा करने के लिए PDF डाउनलोड करें।';

  @override
  String get progressSaved =>
      'प्रगति सहेज ली गई। आप होम से कभी भी जारी रख सकते हैं।';

  @override
  String get gtName => 'साथ बढ़ें';

  @override
  String get gtSubtitle => 'माता-पिता के लिए थेरेपी और सीखना';

  @override
  String get gtHeroBody =>
      'व्यवहार, रोज़मर्रा के कौशल और बातचीत के लिए छोटे वीडियो और घर पर कदम-दर-कदम गतिविधियाँ।';

  @override
  String get gtSearchHint => 'पाठ खोजें';

  @override
  String get gtHelpWith => 'आपको किस बात में मदद चाहिए?';

  @override
  String get gtExplore => 'क्षेत्र के अनुसार देखें';

  @override
  String gtLessonCount(int videos, int guides) {
    return '$videos वीडियो · $guides गाइड';
  }

  @override
  String get gtContinue => 'देखना जारी रखें';

  @override
  String gtResumeAt(String time) {
    return '$time से फिर शुरू करें';
  }

  @override
  String get gtRecent => 'हाल ही में देखे गए';

  @override
  String get gtSaved => 'सहेजे गए';

  @override
  String get gtMyLearning => 'मेरी प्रगति';

  @override
  String get gtChildAge => 'आपके बच्चे की उम्र';

  @override
  String get gtChildAgeHint =>
      'उपयुक्त पाठ पहले देखने के लिए उम्र समूह चुनें। यह स्क्रीनिंग के परिणामों से नहीं लिया जाता।';

  @override
  String get gtAgeAll => 'सभी उम्र';

  @override
  String get gtAgeToddler => '1–3 साल';

  @override
  String get gtAgePreschool => '3–5 साल';

  @override
  String get gtAgeSchool => '5–7+ साल';

  @override
  String gtSuggestedFor(String age) {
    return '$age के लिए सुझाए गए';
  }

  @override
  String get gtCatBt => 'व्यवहार और जुड़ाव';

  @override
  String get gtCatOt => 'रोज़मर्रा के कौशल और खेल';

  @override
  String get gtCatSt => 'बातचीत और भाषा';

  @override
  String get gtCatBtClinical => 'व्यवहार थेरेपी (BT)';

  @override
  String get gtCatOtClinical => 'ऑक्यूपेशनल थेरेपी (OT)';

  @override
  String get gtCatStClinical => 'स्पीच और लैंग्वेज थेरेपी (ST)';

  @override
  String get gtConcernCommunicate => 'बच्चे को बातचीत में मदद';

  @override
  String get gtConcernRoutines => 'रोज़ की दिनचर्या और आत्मनिर्भरता';

  @override
  String get gtConcernFeelings => 'तेज़ भावनाएँ और मुश्किल पल';

  @override
  String get gtConcernSensory => 'संवेदी ज़रूरतों को समझना';

  @override
  String get gtConcernPlay => 'खेल के ज़रिए सीखना';

  @override
  String get gtConcernHelp => 'कब मदद लेनी चाहिए';

  @override
  String get gtVideo => 'वीडियो';

  @override
  String get gtGuide => 'गतिविधि गाइड';

  @override
  String get gtVideos => 'वीडियो';

  @override
  String get gtGuides => 'गतिविधि गाइड';

  @override
  String get gtAudioEn => 'अंग्रेज़ी';

  @override
  String get gtAudioUr => 'उर्दू';

  @override
  String get gtAudioHiUr => 'हिंदी/उर्दू';

  @override
  String get gtAudioUnconfirmed => 'भाषा की पुष्टि नहीं हुई';

  @override
  String get gtSpokenIn => 'बोली गई भाषा';

  @override
  String get gtLessonText => 'पाठ का लेख';

  @override
  String get gtLessonTextNote =>
      'पाठ अंग्रेज़ी और उर्दू में लिखे गए हैं। दूसरी भाषाएँ अभी उपलब्ध नहीं हैं।';

  @override
  String get gtFilters => 'फ़िल्टर';

  @override
  String get gtClear => 'हटाएँ';

  @override
  String get gtAll => 'सभी';

  @override
  String get gtArea => 'क्षेत्र';

  @override
  String get gtType => 'प्रकार';

  @override
  String get gtAudio => 'वीडियो की भाषा';

  @override
  String get gtAge => 'उम्र';

  @override
  String get gtHelpTopic => 'मदद किसमें';

  @override
  String get gtSavedOnly => 'केवल सहेजे गए';

  @override
  String gtResults(int count) {
    return '$count पाठ';
  }

  @override
  String get gtNoResults => 'कोई पाठ नहीं मिला';

  @override
  String get gtNoResultsBody => 'कोई दूसरा शब्द आज़माएँ, या कुछ फ़िल्टर हटाएँ।';

  @override
  String get gtSave => 'सहेजें';

  @override
  String get gtUnsave => 'सहेजे गए से हटाएँ';

  @override
  String get gtMarkDone => 'पूरा हुआ चिह्नित करें';

  @override
  String get gtDone => 'पूरा';

  @override
  String get gtOpenYoutube => 'YouTube में खोलें';

  @override
  String get gtPlay => 'वीडियो चलाएँ';

  @override
  String get gtPlayNote =>
      'YouTube से चलता है। चलाने से पहले कुछ लोड नहीं होता।';

  @override
  String get gtOffline => 'लगता है आप ऑफ़लाइन हैं';

  @override
  String get gtOfflineBody =>
      'वीडियो के लिए इंटरनेट चाहिए। लिखित गतिविधि गाइड इसके बिना भी चलते हैं।';

  @override
  String get gtRetry => 'फिर कोशिश करें';

  @override
  String get gtCantPlay => 'यह वीडियो यहाँ नहीं चल सकता';

  @override
  String get gtCantPlayBody =>
      'आप इसे YouTube ऐप या ब्राउज़र में देख सकते हैं।';

  @override
  String get gtAboutVideo => 'इस वीडियो के बारे में';

  @override
  String get gtMadeBy => 'बनाने वाले';

  @override
  String get gtOriginalTitle => 'मूल शीर्षक';

  @override
  String get gtSafety => 'सुरक्षा';

  @override
  String get gtAtHome => 'माता-पिता इसे घर पर आज़मा सकते हैं';

  @override
  String get gtSources => 'स्रोत और श्रेय';

  @override
  String get gtAttributionVideo =>
      'सारांश Grow Awareness ने लिखा है। वीडियो और उसकी सामग्री उसके निर्माता की है।';

  @override
  String get gtAttributionGuide =>
      'नीचे दिए स्रोतों के आधार पर अपने शब्दों में लिखा गया।';

  @override
  String get gtReviewPending => 'अभी किसी चिकित्सक ने समीक्षा नहीं की';

  @override
  String get gtReviewBody =>
      'यह सामान्य जानकारी है, इलाज की योजना नहीं। अपने बच्चे के डॉक्टर या थेरेपिस्ट की सलाह मानें।';

  @override
  String get gtDisclaimerTitle => 'कृपया ध्यान दें';

  @override
  String get gtDisclaimerBody =>
      '\"साथ बढ़ें\" घर पर सीखने में मदद करता है। यह निदान नहीं करता और योग्य विशेषज्ञ की जाँच या थेरेपी की जगह नहीं लेता। जो गतिविधि बच्चे को परेशान करे उसे रोक दें।';

  @override
  String get gtRelated => 'संबंधित पाठ';

  @override
  String get gtProgress => 'आपकी प्रगति';

  @override
  String gtDoneOf(int done, int total) {
    return '$total में से $done पूरे';
  }

  @override
  String get gtEmptySaved => 'अभी कुछ सहेजा नहीं गया';

  @override
  String get gtEmptySavedBody => 'किसी पाठ को यहाँ रखने के लिए बुकमार्क दबाएँ।';

  @override
  String get gtEmptyLearning => 'आपकी प्रगति यहाँ दिखेगी';

  @override
  String get gtEmptyLearningBody =>
      'शुरू करने के लिए कोई पाठ खोलें। सब कुछ सिर्फ़ इसी फ़ोन पर रहता है।';

  @override
  String get gtLoadError => 'पाठ लोड नहीं हो सके';

  @override
  String get gtLoadErrorBody =>
      'फिर कोशिश करें। अगर बार-बार हो तो ऐप अपडेट करें।';

  @override
  String get gtStartHere => 'यहाँ से शुरू करें';

  @override
  String get gtHomeCardBody =>
      'व्यवहार, रोज़ के कौशल और बातचीत के लिए वीडियो और घरेलू गतिविधियाँ।';

  @override
  String get gtExternalLink => 'ऐप के बाहर खुलता है';

  @override
  String get gtLinkFailed => 'लिंक नहीं खुल सका';

  @override
  String get gtNext => 'अगला स्तर';

  @override
  String get gtBeginner => 'शुरुआत के लिए अच्छा';

  @override
  String get gtLevel => 'स्तर';

  @override
  String get gtClearLearning => 'सीखने की प्रगति हटाएँ';
}
