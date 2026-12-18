// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Pushto Pashto (`ps`).
class AppLocalizationsPs extends AppLocalizations {
  AppLocalizationsPs([String locale = 'ps']) : super(locale);

  @override
  String get appName => 'Grow Awareness';

  @override
  String get appSubtitle => 'د ماشوم پرمختیا چک';

  @override
  String get chooseLanguage => 'خپله ژبه غوره کړئ';

  @override
  String get languageHint => 'تاسو کولی شئ دا هر وخت په ترتیباتو کې بدل کړئ.';

  @override
  String get continueBtn => 'ادامه ورکړئ';

  @override
  String get menu => 'مینو';

  @override
  String get home => 'کور';

  @override
  String get history => 'تاریخ';

  @override
  String get settings => 'ترتیبات';

  @override
  String get aboutAutism => 'د آټیزم او عصبي تنوع په اړه';

  @override
  String get language => 'ژبه';

  @override
  String get heroTitle => 'ابتدايي پراختیا او د آټیزم سکرینینګ';

  @override
  String get heroBody =>
      'د 12 میاشتو څخه تر 7+ کلونو پورې د ماشومانو د والدینو لپاره نرم چیک ان. د خپل ماشوم په اړه ساده پوښتنو ته ځواب ووایاست او روښانه، مهربانه لارښوونه ترلاسه کړئ.';

  @override
  String get startScreening => 'سکرینینګ پیل کړئ';

  @override
  String get learnMore => 'نور زده کړه';

  @override
  String get howItWorks => 'دا څنګه کار کوي';

  @override
  String get step1 => 'موږ ته د خپل ماشوم په اړه ووایاست';

  @override
  String get step2 => 'پوښتنو ته ځواب ورکړئ، په یو وخت کې یوه برخه';

  @override
  String get step3 => 'د خپل ماشوم پایله وګورئ او دا څه معنی لري';

  @override
  String get step4 => 'لارښوونې، راتلونکی ګامونه او د PDF راپور ترلاسه کړئ';

  @override
  String get privacyTitle => 'ستاسو محرمیت';

  @override
  String get privacyBody =>
      'د ازموینې ځوابونه په همدې تلیفون کې پاتې کیږي او چېرته نه لیږل کیږي. د «یوځای وده» ویډیوګانې یوازې د چلولو پر مهال له یوټیوب نه چلیږي.';

  @override
  String get disclaimerTitle => 'مهم';

  @override
  String get continueDraft => 'سکرینینګ ته دوام ورکړئ';

  @override
  String draftFor(String name) {
    return 'په پرمختګ کې: $name';
  }

  @override
  String startedOn(String date) {
    return 'پیل شو $date';
  }

  @override
  String get childInfoTitle => 'ستاسو د ماشوم په اړه';

  @override
  String get parentName => 'د مور او پلار نوم';

  @override
  String get childName => 'د ماشوم نوم (اختیاري)';

  @override
  String get childSex => 'د ماشوم جنس (اختیاري)';

  @override
  String get boy => 'هلک';

  @override
  String get girl => 'نجلۍ';

  @override
  String get sexOther => 'نور';

  @override
  String get dateOfBirth => 'د زیږون نیټه';

  @override
  String get day => 'ورځ';

  @override
  String get month => 'میاشت';

  @override
  String get year => 'کال';

  @override
  String ageMonths(String months) {
    return 'عمر: $months میاشتې';
  }

  @override
  String ageGroupSelected(String group) {
    return 'د پوښتنې ټولګه: $group';
  }

  @override
  String get requiredField => 'مهرباني وکړئ دا ساحه ډکه کړئ';

  @override
  String get chooseDob => 'مهرباني وکړئ د زیږون نیټه وټاکئ';

  @override
  String get tooYoung => 'دا چک په 12 میاشتو کې پیل کیږي.';

  @override
  String get changeGroup => 'د پوښتنې ترتیب بدل کړئ';

  @override
  String get next => 'بل';

  @override
  String get back => 'شاته';

  @override
  String get finish => 'پایله وګورئ';

  @override
  String sectionOf(String current, String total) {
    return 'د $total برخه $current';
  }

  @override
  String answeredCount(String answered, String total) {
    return '$answered د $total ځواب';
  }

  @override
  String questionsLeft(String count) {
    return '$count پوښتنې پاتې دي';
  }

  @override
  String get pleaseAnswerAll =>
      'مهرباني وکړئ په دې برخه کې د دوام لپاره ټولو پوښتنو ته ځواب ووایاست.';

  @override
  String get unanswered => 'تر اوسه ځواب نه دی ورکړل شوی';

  @override
  String get example => 'بېلګه';

  @override
  String get note => 'نوټ';

  @override
  String get backgroundFactor => 'د شاليد فکتور';

  @override
  String get generalHealth => 'عمومي روغتیا - نه د آټیزم ځانګړی';

  @override
  String get redFlagBadge => 'مهمه نښه';

  @override
  String questionOf(String current, String total) {
    return 'پوښتنه $current د $total';
  }

  @override
  String get focusModeTitle => 'په یو وخت کې یوه پوښتنه';

  @override
  String get resultTitle => 'پایله';

  @override
  String get zoneGreen => 'شنه زون';

  @override
  String get zoneGrey => 'خړ زون';

  @override
  String get zoneOrange => 'نارنجي زون';

  @override
  String get zoneRed => 'سور زون';

  @override
  String get autismSignsScore => 'ټولنیز او ارتباطي نښې';

  @override
  String get milestonesScore => 'میلونه';

  @override
  String get healthCheck => 'د روغتیا معاینه';

  @override
  String get backgroundFactors => 'د شاليد عوامل';

  @override
  String scoreOf(String score, String max) {
    return '$score د $max';
  }

  @override
  String get lowerIsBetter => 'ټیټې نمرې د لیدلو لپاره لږې نښې معنی لري.';

  @override
  String get whyThisResult => 'ولې دا پایله';

  @override
  String reasonBase(String score, String max) {
    return 'د B-E ټول برخو پر بنسټ: $score د $max.';
  }

  @override
  String get reasonMilestone =>
      '3 یا ډیرو میلونو ته \"نه\" ځواب ورکړل شو، نو پایله یې لږترلږه نارنجي ده.';

  @override
  String get reasonWorry =>
      'تاسو وویل چې تاسو اندیښمن یاست، نو پایله یې لږترلږه خړ ده.';

  @override
  String get reasonBackground =>
      'د شالید فکتورونو پایله له خړ څخه نارنج ته پورته کړه.';

  @override
  String get reasonRegression =>
      'د مهارتونو له لاسه ورکولو راپور ورکړل شوی، نو مهرباني وکړئ اوس یو ډاکټر وګورئ.';

  @override
  String get sectionBreakdown => 'د برخې ماتول';

  @override
  String sectionLabel(String id) {
    return 'برخه $id';
  }

  @override
  String get importantSigns => 'د ډاکټر سره د بحث لپاره مهمې نښې';

  @override
  String get noRedFlags => 'هیڅ مهمې نښې نښانې نه وې.';

  @override
  String get homeTips => 'تاسو په کور کې څه کولی شئ';

  @override
  String get doctorChecklist => 'ستاسو د ډاکټر لیدو لپاره چمتو کول';

  @override
  String get recommendations => 'سپارښتنې';

  @override
  String get nextSteps => 'راتلونکی ګامونه';

  @override
  String get rescreenTitle => 'د بیا کتنې وړاندیز شوی';

  @override
  String rescreenGreen(String date) {
    return 'د راتلونکي عمر په مرحله کې بیا وګورئ، شاوخوا $date.';
  }

  @override
  String rescreenGrey(String date) {
    return 'په 3 میاشتو کې بیا وګورئ، شاوخوا $date.';
  }

  @override
  String get rescreenDoctor =>
      'د خپل ډاکټر مشوره تعقیب کړئ. تاسو کولی شئ د لیدنې وروسته بیا وګورئ.';

  @override
  String healthItemsFound(String count, String total) {
    return '$count د $total روغتیایی توکي د ډاکټر سره د بحث لپاره';
  }

  @override
  String get noHealthItems => 'هیڅ عمومي روغتیایی توکي په نښه شوي ندي.';

  @override
  String backgroundItemsFound(String count) {
    return '$count د شاليد عوامل په نښه شوي';
  }

  @override
  String get downloadPdf => 'د PDF راپور ډاونلوډ کړئ';

  @override
  String get share => 'شریکول';

  @override
  String get print => 'چاپ';

  @override
  String get delete => 'ړنګول';

  @override
  String get savedToHistory => 'په اوتومات ډول تاریخ ته خوندي شوی';

  @override
  String get pdfSaved => 'راپور خوندي شو';

  @override
  String pdfSavedTo(String path) {
    return 'خوندي شوي: $path';
  }

  @override
  String get open => 'خلاص';

  @override
  String get close => 'تړل';

  @override
  String get pdfFailed => 'راپور نشي جوړولی. مهرباني وکړئ بیا هڅه وکړئ.';

  @override
  String get deleteConfirmTitle => 'دا پایله حذف کړئ؟';

  @override
  String get deleteConfirmBody => 'دا نشي رد کیدی.';

  @override
  String get cancel => 'لغوه کړئ';

  @override
  String get historyEmpty =>
      'تراوسه هیڅ سکرینینګ نشته. بشپړ شوي سکرینینګ دلته په اوتومات ډول خوندي کیږي.';

  @override
  String get allChildren => 'ټول ماشومان';

  @override
  String get groupByChild => 'د ماشوم په واسطه ګروپ';

  @override
  String get progressTitle => 'د وخت په تیریدو سره پرمختګ';

  @override
  String screeningsCount(String count) {
    return '$count سکرینینګ';
  }

  @override
  String get viewProgress => 'پرمختګ وګورئ';

  @override
  String get textSize => 'د متن اندازه';

  @override
  String get reduceMotion => 'حرکت کم کړئ';

  @override
  String get reduceMotionHint => 'حرکتونه او لیږدونه بند کړئ.';

  @override
  String get focusMode => 'په یو وخت کې یوه پوښتنه';

  @override
  String get focusModeHint => 'په هر سکرین کې یوه پوښتنه وښایاست.';

  @override
  String get clearData => 'ټول خوندي شوي ډاټا حذف کړئ';

  @override
  String get clearDataConfirm => 'له دې تلیفون څخه ټول تاریخ او مسودې حذف کړئ؟';

  @override
  String get reportTitle => 'د ماشوم د پراختیا د سکرینینګ راپور';

  @override
  String get reportDate => 'نیټه';

  @override
  String get reportChild => 'ماشوم';

  @override
  String get reportParent => 'مور او پلار';

  @override
  String get reportAge => 'عمر';

  @override
  String get reportGroup => 'د پوښتنې ترتیب';

  @override
  String get reportLanguage => 'ژبه';

  @override
  String get reportAnswers => 'ټولې پوښتنې او ځوابونه';

  @override
  String get reportQuestion => 'پوښتنه';

  @override
  String get reportAnswer => 'ځواب';

  @override
  String page(String current, String total) {
    return 'پاڼه $current د $total';
  }

  @override
  String get notProvided => 'نه دی ورکړل شوی';

  @override
  String get generatedBy =>
      'په دې وسیله د Grow Awareness لخوا تولید شوی. تشخیص نه دی.';

  @override
  String get sourcesLabel => 'سرچینې';

  @override
  String years(String count) {
    return '$count کاله';
  }

  @override
  String months(String count) {
    return '$count میاشتې';
  }

  @override
  String get noName => 'ماشوم';

  @override
  String get reportSex => 'جنس';

  @override
  String sectionHeading(String letter, String name) {
    return 'برخه $letter: $name';
  }

  @override
  String get onbTitle1 => 'هره مرحله مهمه ده';

  @override
  String get onbBody1 => 'د خپل ماشوم وده په ډېر باور سره وپېژنئ.';

  @override
  String get onbTitle2 => 'خپل ماشوم ښه وپېژنئ';

  @override
  String get onbBody2 =>
      'د یوې ساده لارښوونې له لارې د عمر سره سمې د ودې پوښتنې وګورئ.';

  @override
  String get onbTitle3 => 'بل ګام په باور سره پورته کړئ';

  @override
  String get onbBody3 =>
      'د پوهېدو وړ پایلې ترلاسه کړئ، او د اړتیا په وخت کې د متخصص مرستې ته د رسېدو لارښوونه.';

  @override
  String get skip => 'پرېږدئ';

  @override
  String get getStarted => 'پیل کړئ';

  @override
  String get onbDisclaimer =>
      'Grow Awareness د مور او پلار لپاره د معاینې یوه مرستندویه وسیله ده. دا تشخیص نه کوي.';

  @override
  String get guidedBy => 'د متخصصینو تر څارنې لاندې جوړ شوی';

  @override
  String get homeHeadline => 'هره مرحله مهمه ده.';

  @override
  String get homeSubline => 'د خپل ماشوم وده ګام په ګام وپېژنئ.';

  @override
  String get startDevScreening => 'د ودې معاینه پیل کړئ';

  @override
  String get ageRangeChip => '12 میاشتې – 7+ کاله';

  @override
  String get durationChip => 'شاوخوا 10 دقیقې';

  @override
  String get privateChip => 'ستاسو په تلیفون کې پاتې کېږي';

  @override
  String get latestCheck => 'وروستۍ معاینه';

  @override
  String get viewAll => 'ټول وګورئ';

  @override
  String get learn => 'زده کړه';

  @override
  String get learnTeaserBody =>
      'د اوټیزم، ودې او د مرستې د وخت په اړه روښانه او نرم معلومات.';

  @override
  String get read => 'ولولئ';

  @override
  String get continueWhereLeft => 'له هماغه ځایه دوام ورکړئ';

  @override
  String get childInfoIntro =>
      'یو څو معلومات موږ سره مرسته کوي چې ستاسو د ماشوم د عمر لپاره سمې پوښتنې وټاکو.';

  @override
  String get privacyShort =>
      'یوازې په همدې تلیفون کې خوندي کېږي. هېڅ شی چېرته نه لیږل کېږي.';

  @override
  String get accessibility => 'لاسرسی';

  @override
  String get dataSection => 'ستاسو معلومات';

  @override
  String get historyEmptyTitle => 'تر اوسه کومه معاینه نشته';

  @override
  String get textPreview => 'متن به داسې ښکاري.';

  @override
  String get resultScale => 'د پایلې پیمانه';

  @override
  String get yourReport => 'ستاسو راپور';

  @override
  String get yourReportBody =>
      'د ساتلو، چاپولو یا له ډاکټر سره د شریکولو لپاره PDF ډاونلوډ کړئ.';

  @override
  String get progressSaved =>
      'پرمختګ خوندي شو. تاسو هر وخت له کور څخه دوام ورکولی شئ.';

  @override
  String get gtName => 'یوځای وده';

  @override
  String get gtSubtitle => 'د مور او پلار لپاره درملنه او زده کړه';

  @override
  String get gtHeroBody =>
      'د چلند، ورځنیو مهارتونو او خبرو اترو لپاره لنډې ویډیوګانې او په کور کې ګام په ګام فعالیتونه.';

  @override
  String get gtSearchHint => 'لوستونه ولټوئ';

  @override
  String get gtHelpWith => 'تاسو په څه کې مرسته غواړئ؟';

  @override
  String get gtExplore => 'د برخې له مخې وګورئ';

  @override
  String gtLessonCount(int videos, int guides) {
    return '$videos ویډیوګانې · $guides لارښودونه';
  }

  @override
  String get gtContinue => 'لیدل جاري وساتئ';

  @override
  String gtResumeAt(String time) {
    return 'له $time څخه بیا پیل';
  }

  @override
  String get gtRecent => 'وروستي لیدل شوي';

  @override
  String get gtSaved => 'خوندي شوي';

  @override
  String get gtMyLearning => 'زما زده کړه';

  @override
  String get gtChildAge => 'ستاسو د ماشوم عمر';

  @override
  String get gtChildAgeHint =>
      'د مناسبو لوستونو د لومړي لیدو لپاره د عمر ډله وټاکئ. دا د ازموینې له پایلو نه اخیستل کیږي.';

  @override
  String get gtAgeAll => 'ټول عمرونه';

  @override
  String get gtAgeToddler => '1–3 کاله';

  @override
  String get gtAgePreschool => '3–5 کاله';

  @override
  String get gtAgeSchool => '5–7+ کاله';

  @override
  String gtSuggestedFor(String age) {
    return 'د $age لپاره وړاندیز شوي';
  }

  @override
  String get gtCatBt => 'چلند او اړیکه';

  @override
  String get gtCatOt => 'ورځني مهارتونه او لوبې';

  @override
  String get gtCatSt => 'خبرې اترې او ژبه';

  @override
  String get gtCatBtClinical => 'چلندي درملنه (BT)';

  @override
  String get gtCatOtClinical => 'مسلکي درملنه (OT)';

  @override
  String get gtCatStClinical => 'د وینا او ژبې درملنه (ST)';

  @override
  String get gtConcernCommunicate => 'له ماشوم سره په خبرو کې مرسته';

  @override
  String get gtConcernRoutines => 'ورځنی معمول او خپلواکي';

  @override
  String get gtConcernFeelings => 'قوي احساسات او سخت شیبې';

  @override
  String get gtConcernSensory => 'حسي اړتیاوې پوهېدل';

  @override
  String get gtConcernPlay => 'د لوبو له لارې زده کړه';

  @override
  String get gtConcernHelp => 'کله مرسته وغواړو';

  @override
  String get gtVideo => 'ویډیو';

  @override
  String get gtGuide => 'د فعالیت لارښود';

  @override
  String get gtVideos => 'ویډیوګانې';

  @override
  String get gtGuides => 'د فعالیت لارښودونه';

  @override
  String get gtAudioEn => 'انګلیسي';

  @override
  String get gtAudioUr => 'اردو';

  @override
  String get gtAudioHiUr => 'هندي/اردو';

  @override
  String get gtAudioUnconfirmed => 'ژبه تایید شوې نه ده';

  @override
  String get gtSpokenIn => 'ویل شوې ژبه';

  @override
  String get gtLessonText => 'د لوست متن';

  @override
  String get gtLessonTextNote =>
      'د لوستونو متن په انګلیسي او اردو کې دی. نورې ژبې لا شتون نه لري.';

  @override
  String get gtFilters => 'فلټرونه';

  @override
  String get gtClear => 'پاک کړئ';

  @override
  String get gtAll => 'ټول';

  @override
  String get gtArea => 'برخه';

  @override
  String get gtType => 'ډول';

  @override
  String get gtAudio => 'د ویډیو ژبه';

  @override
  String get gtAge => 'عمر';

  @override
  String get gtHelpTopic => 'مرسته په';

  @override
  String get gtSavedOnly => 'یوازې خوندي شوي';

  @override
  String gtResults(int count) {
    return '$count لوستونه';
  }

  @override
  String get gtNoResults => 'هیڅ لوست ونه موندل شو';

  @override
  String get gtNoResultsBody => 'بله کلمه وازمویئ، یا ځینې فلټرونه لرې کړئ.';

  @override
  String get gtSave => 'خوندي کړئ';

  @override
  String get gtUnsave => 'له خوندي شویو لرې کړئ';

  @override
  String get gtMarkDone => 'بشپړ په نښه کړئ';

  @override
  String get gtDone => 'بشپړ';

  @override
  String get gtOpenYoutube => 'په یوټیوب کې پرانیزئ';

  @override
  String get gtPlay => 'ویډیو وچلوئ';

  @override
  String get gtPlayNote =>
      'له یوټیوب نه چلیږي. تر هغه چې وچلوئ هیڅ نه پورته کیږي.';

  @override
  String get gtOffline => 'داسې ښکاري چې تاسو آفلاین یاست';

  @override
  String get gtOfflineBody =>
      'ویډیوګانو ته انټرنیټ اړین دی. لیکلي لارښودونه پرته له هغه کار کوي.';

  @override
  String get gtRetry => 'بیا هڅه وکړئ';

  @override
  String get gtCantPlay => 'دا ویډیو دلته نه شي چلېدای';

  @override
  String get gtCantPlayBody =>
      'تاسو یې لا هم په یوټیوب ایپ یا براوزر کې لیدلی شئ.';

  @override
  String get gtAboutVideo => 'د دې ویډیو په اړه';

  @override
  String get gtMadeBy => 'جوړونکی';

  @override
  String get gtOriginalTitle => 'اصلي سرلیک';

  @override
  String get gtSafety => 'خوندیتوب';

  @override
  String get gtAtHome => 'مور او پلار دا په کور کې ازمویلی شي';

  @override
  String get gtSources => 'سرچینې او منسوبول';

  @override
  String get gtAttributionVideo =>
      'لنډیز د Grow Awareness لخوا لیکل شوی. ویډیو او منځپانګه یې د جوړونکي ده.';

  @override
  String get gtAttributionGuide =>
      'د لاندې سرچینو پر بنسټ زموږ په خپلو ټکو لیکل شوی.';

  @override
  String get gtReviewPending => 'لا د کلینیکي متخصص لخوا نه دی کتل شوی';

  @override
  String get gtReviewBody =>
      'دا عمومي معلومات دي، د درملنې پلان نه. د خپل ماشوم د ډاکټر یا معالج مشوره ومنئ.';

  @override
  String get gtDisclaimerTitle => 'مهرباني وکړئ پام وکړئ';

  @override
  String get gtDisclaimerBody =>
      '«یوځای وده» په کور کې زده کړې ته مرسته کوي. دا تشخیص نه کوي او د وړ متخصص د ارزونې یا درملنې ځای نه نیسي. هر هغه فعالیت ودروئ چې ماشوم مو خفه کوي.';

  @override
  String get gtRelated => 'اړوند لوستونه';

  @override
  String get gtProgress => 'ستاسو پرمختګ';

  @override
  String gtDoneOf(int done, int total) {
    return 'له $total څخه $done بشپړ';
  }

  @override
  String get gtEmptySaved => 'لا هیڅ خوندي شوی نه دی';

  @override
  String get gtEmptySavedBody => 'د لوست د دلته ساتلو لپاره نښه کېکاږئ.';

  @override
  String get gtEmptyLearning => 'ستاسو زده کړه به دلته ښکاره شي';

  @override
  String get gtEmptyLearningBody =>
      'د پیل لپاره هر لوست پرانیزئ. هر څه یوازې په دې تلیفون کې ساتل کیږي.';

  @override
  String get gtLoadError => 'لوستونه پورته نه شول';

  @override
  String get gtLoadErrorBody => 'بیا هڅه وکړئ. که تکرار شي، ایپ تازه کړئ.';

  @override
  String get gtStartHere => 'له دې ځایه پیل کړئ';

  @override
  String get gtHomeCardBody =>
      'د چلند، ورځنیو مهارتونو او خبرو لپاره ویډیوګانې او کورني فعالیتونه.';

  @override
  String get gtExternalLink => 'له ایپ بهر پرانیستل کیږي';

  @override
  String get gtLinkFailed => 'لینک پرانیستل نه شو';

  @override
  String get gtNext => 'بله کچه';

  @override
  String get gtBeginner => 'د پیل لپاره ښه';

  @override
  String get gtLevel => 'کچه';

  @override
  String get gtClearLearning => 'د زده کړې پرمختګ پاک کړئ';
}
