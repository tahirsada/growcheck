// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'Grow Awareness';

  @override
  String get appSubtitle => 'فحص نمو الطفل';

  @override
  String get chooseLanguage => 'اختر لغتك';

  @override
  String get languageHint => 'يمكنك تغيير هذا في أي وقت في الإعدادات.';

  @override
  String get continueBtn => 'يكمل';

  @override
  String get menu => 'قائمة طعام';

  @override
  String get home => 'الرئيسية';

  @override
  String get history => 'تاريخ';

  @override
  String get settings => 'إعدادات';

  @override
  String get aboutAutism => 'حول التوحد والتنوع العصبي';

  @override
  String get language => 'لغة';

  @override
  String get heroTitle => 'التنمية المبكرة وفحص التوحد';

  @override
  String get heroBody =>
      'تسجيل وصول لطيف لآباء الأطفال الذين تتراوح أعمارهم بين 12 شهرًا و7 سنوات فما فوق. أجب عن الأسئلة البسيطة المتعلقة بطفلك واحصل على إرشادات واضحة ولطيفة.';

  @override
  String get startScreening => 'ابدأ الفحص';

  @override
  String get learnMore => 'يتعلم أكثر';

  @override
  String get howItWorks => 'كيف يعمل';

  @override
  String get step1 => 'أخبرنا عن طفلك';

  @override
  String get step2 => 'الإجابة على الأسئلة، قسم واحد في وقت واحد';

  @override
  String get step3 => 'شاهد نتيجة طفلك وماذا تعني';

  @override
  String get step4 => 'احصل على النصائح والخطوات التالية وتقرير PDF';

  @override
  String get privacyTitle => 'خصوصيتك';

  @override
  String get privacyBody =>
      'تبقى إجابات الفحص على هذا الهاتف ولا تُرسل إلى أي مكان. تُشغَّل فيديوهات «ننمو معًا» من YouTube فقط عند الضغط على تشغيل.';

  @override
  String get disclaimerTitle => 'مهم';

  @override
  String get continueDraft => 'مواصلة الفحص';

  @override
  String draftFor(String name) {
    return 'قيد التقدم: $name';
  }

  @override
  String startedOn(String date) {
    return 'بدأت $date';
  }

  @override
  String get childInfoTitle => 'عن طفلك';

  @override
  String get parentName => 'اسم الوالد أو الوصي';

  @override
  String get childName => 'اسم الطفل (اختياري)';

  @override
  String get childSex => 'جنس الطفل (اختياري)';

  @override
  String get boy => 'ولد';

  @override
  String get girl => 'بنت';

  @override
  String get sexOther => 'آخر';

  @override
  String get dateOfBirth => 'تاريخ الميلاد';

  @override
  String get day => 'يوم';

  @override
  String get month => 'شهر';

  @override
  String get year => 'سنة';

  @override
  String ageMonths(String months) {
    return 'العمر: $months أشهر';
  }

  @override
  String ageGroupSelected(String group) {
    return 'مجموعة الأسئلة: $group';
  }

  @override
  String get requiredField => 'يرجى ملء هذا الحقل';

  @override
  String get chooseDob => 'الرجاء اختيار تاريخ الميلاد';

  @override
  String get tooYoung => 'يبدأ هذا الفحص في عمر 12 شهرًا.';

  @override
  String get changeGroup => 'تغيير مجموعة الأسئلة';

  @override
  String get next => 'التالي';

  @override
  String get back => 'خلف';

  @override
  String get finish => 'انظر النتيجة';

  @override
  String sectionOf(String current, String total) {
    return 'القسم $current من $total';
  }

  @override
  String answeredCount(String answered, String total) {
    return 'تم الرد على $answered من $total';
  }

  @override
  String questionsLeft(String count) {
    return '$count الأسئلة المتبقية';
  }

  @override
  String get pleaseAnswerAll =>
      'يرجى الإجابة على جميع الأسئلة في هذا القسم للمتابعة.';

  @override
  String get unanswered => 'لم تتم الإجابة عليه بعد';

  @override
  String get example => 'مثال';

  @override
  String get note => 'ملحوظة';

  @override
  String get backgroundFactor => 'عامل الخلفية';

  @override
  String get generalHealth => 'الصحة العامة – ليست خاصة بالتوحد';

  @override
  String get redFlagBadge => 'علامة مهمة';

  @override
  String questionOf(String current, String total) {
    return 'السؤال $current من $total';
  }

  @override
  String get focusModeTitle => 'سؤال واحد في وقت واحد';

  @override
  String get resultTitle => 'نتيجة';

  @override
  String get zoneGreen => 'المنطقة الخضراء';

  @override
  String get zoneGrey => 'المنطقة الرمادية';

  @override
  String get zoneOrange => 'المنطقة البرتقالية';

  @override
  String get zoneRed => 'المنطقة الحمراء';

  @override
  String get autismSignsScore => 'علامات التواصل الاجتماعي';

  @override
  String get milestonesScore => 'المعالم';

  @override
  String get healthCheck => 'فحص الصحة';

  @override
  String get backgroundFactors => 'العوامل الخلفية';

  @override
  String scoreOf(String score, String max) {
    return '$score من $max';
  }

  @override
  String get lowerIsBetter =>
      'الدرجات المنخفضة تعني عددًا أقل من العلامات التي يجب النظر إليها.';

  @override
  String get whyThisResult => 'لماذا هذه النتيجة';

  @override
  String reasonBase(String score, String max) {
    return 'بناءً على إجمالي الأقسام من ب إلى هـ: $score من $max.';
  }

  @override
  String get reasonMilestone =>
      'تمت الإجابة على 3 مراحل رئيسية أو أكثر بـ \"لا\"، وبالتالي تكون النتيجة برتقالية على الأقل.';

  @override
  String get reasonWorry =>
      'لقد قلت أنك قلق، وبالتالي فإن النتيجة ستكون رمادية على الأقل.';

  @override
  String get reasonBackground =>
      'أدت عوامل الخلفية إلى رفع النتيجة من الرمادي إلى البرتقالي.';

  @override
  String get reasonRegression =>
      'تم الإبلاغ عن فقدان المهارات، لذا يرجى مراجعة الطبيب الآن.';

  @override
  String get sectionBreakdown => 'انهيار القسم';

  @override
  String sectionLabel(String id) {
    return 'القسم $id';
  }

  @override
  String get importantSigns => 'علامات مهمة يجب مناقشتها مع الطبيب';

  @override
  String get noRedFlags => 'لم يتم وضع علامة على أي علامات مهمة.';

  @override
  String get homeTips => 'ما يمكنك القيام به في المنزل';

  @override
  String get doctorChecklist => 'التحضير لزيارة طبيبك';

  @override
  String get recommendations => 'التوصيات';

  @override
  String get nextSteps => 'الخطوات التالية';

  @override
  String get rescreenTitle => 'اقترح إعادة الفحص';

  @override
  String rescreenGreen(String date) {
    return 'تحقق مرة أخرى في المرحلة العمرية التالية، حوالي $date.';
  }

  @override
  String rescreenGrey(String date) {
    return 'تحقق مرة أخرى خلال 3 أشهر، حوالي $date.';
  }

  @override
  String get rescreenDoctor =>
      'اتبع نصيحة طبيبك. يمكنك التحقق مرة أخرى بعد الزيارة.';

  @override
  String healthItemsFound(String count, String total) {
    return '$count من $total بنود صحية للمناقشة مع الطبيب';
  }

  @override
  String get noHealthItems => 'لم يتم وضع علامة على أي عناصر الصحة العامة.';

  @override
  String backgroundItemsFound(String count) {
    return '$count تم وضع علامة على العوامل الخلفية';
  }

  @override
  String get downloadPdf => 'تحميل التقرير بصيغة PDF';

  @override
  String get share => 'يشارك';

  @override
  String get print => 'مطبعة';

  @override
  String get delete => 'يمسح';

  @override
  String get savedToHistory => 'تم الحفظ في التاريخ تلقائيًا';

  @override
  String get pdfSaved => 'تم حفظ التقرير';

  @override
  String pdfSavedTo(String path) {
    return 'تم الحفظ في: $path';
  }

  @override
  String get open => 'يفتح';

  @override
  String get close => 'يغلق';

  @override
  String get pdfFailed => 'لا يمكن إنشاء التقرير. يرجى المحاولة مرة أخرى.';

  @override
  String get deleteConfirmTitle => 'هل تريد حذف هذه النتيجة؟';

  @override
  String get deleteConfirmBody => 'لا يمكن التراجع عن هذا.';

  @override
  String get cancel => 'يلغي';

  @override
  String get historyEmpty =>
      'لا يوجد عروض بعد. يتم حفظ العروض المكتملة هنا تلقائيًا.';

  @override
  String get allChildren => 'جميع الأطفال';

  @override
  String get groupByChild => 'المجموعة حسب الطفل';

  @override
  String get progressTitle => 'التقدم مع مرور الوقت';

  @override
  String screeningsCount(String count) {
    return '$count العروض';
  }

  @override
  String get viewProgress => 'عرض التقدم';

  @override
  String get textSize => 'حجم النص';

  @override
  String get reduceMotion => 'تقليل الحركة';

  @override
  String get reduceMotionHint => 'قم بإيقاف تشغيل الرسوم المتحركة والانتقالات.';

  @override
  String get focusMode => 'سؤال واحد في وقت واحد';

  @override
  String get focusModeHint => 'عرض سؤال واحد على كل شاشة.';

  @override
  String get clearData => 'حذف كافة البيانات المحفوظة';

  @override
  String get clearDataConfirm =>
      'هل تريد حذف كل السجل والمسودات من هذا الهاتف؟';

  @override
  String get reportTitle => 'تقرير فحص نمو الطفل';

  @override
  String get reportDate => 'تاريخ';

  @override
  String get reportChild => 'طفل';

  @override
  String get reportParent => 'الوالد / الوصي';

  @override
  String get reportAge => 'عمر';

  @override
  String get reportGroup => 'مجموعة الأسئلة';

  @override
  String get reportLanguage => 'لغة';

  @override
  String get reportAnswers => 'جميع الأسئلة والأجوبة';

  @override
  String get reportQuestion => 'سؤال';

  @override
  String get reportAnswer => 'إجابة';

  @override
  String page(String current, String total) {
    return 'الصفحة $current من $total';
  }

  @override
  String get notProvided => 'غير متوفر';

  @override
  String get generatedBy =>
      'تم إنشاؤها بواسطة Grow Awareness على هذا الجهاز. ليس تشخيصا.';

  @override
  String get sourcesLabel => 'مصادر';

  @override
  String years(String count) {
    return '$count سنة';
  }

  @override
  String months(String count) {
    return '$count أشهر';
  }

  @override
  String get noName => 'طفل';

  @override
  String get reportSex => 'الجنس';

  @override
  String sectionHeading(String letter, String name) {
    return 'القسم $letter: $name';
  }

  @override
  String get onbTitle1 => 'كل مرحلة نموّ مهمّة';

  @override
  String get onbBody1 => 'افهم نموّ طفلك بثقة أكبر.';

  @override
  String get onbTitle2 => 'افهم طفلك بشكل أفضل';

  @override
  String get onbBody2 =>
      'استكشف أسئلة نموّ مناسبة لعمر طفلك من خلال تجربة موجّهة وبسيطة.';

  @override
  String get onbTitle3 => 'اتخذ الخطوة التالية بثقة';

  @override
  String get onbBody3 =>
      'احصل على نتائج فحص سهلة الفهم وإرشادات لطلب الدعم المتخصص عند الحاجة.';

  @override
  String get skip => 'تخطٍّ';

  @override
  String get getStarted => 'ابدأ';

  @override
  String get onbDisclaimer =>
      'Grow Awareness أداة فحص مساعدة للوالدين، ولا تقدّم تشخيصًا.';

  @override
  String get guidedBy => 'طُوِّر تحت إشراف مختصين';

  @override
  String get homeHeadline => 'كل مرحلة نموّ مهمّة.';

  @override
  String get homeSubline => 'افهم نموّ طفلك خطوة بخطوة.';

  @override
  String get startDevScreening => 'ابدأ فحص النموّ';

  @override
  String get ageRangeChip => '12 شهرًا – 7+ سنوات';

  @override
  String get durationChip => 'نحو 10 دقائق';

  @override
  String get privateChip => 'تبقى على هاتفك';

  @override
  String get latestCheck => 'آخر فحص';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get learn => 'تعلّم';

  @override
  String get learnTeaserBody =>
      'معلومات واضحة ولطيفة عن التوحد والنموّ ومتى تطلب الدعم.';

  @override
  String get read => 'اقرأ';

  @override
  String get continueWhereLeft => 'تابع من حيث توقفت';

  @override
  String get childInfoIntro =>
      'تساعدنا بعض التفاصيل على اختيار الأسئلة المناسبة لعمر طفلك.';

  @override
  String get privacyShort => 'تُحفظ على هذا الهاتف فقط، ولا يُرسل أي شيء.';

  @override
  String get accessibility => 'إمكانية الوصول';

  @override
  String get dataSection => 'بياناتك';

  @override
  String get historyEmptyTitle => 'لا توجد فحوصات بعد';

  @override
  String get textPreview => 'هكذا سيبدو النص.';

  @override
  String get resultScale => 'مقياس النتيجة';

  @override
  String get yourReport => 'تقريرك';

  @override
  String get yourReportBody =>
      'نزّل ملف PDF للاحتفاظ به أو طباعته أو مشاركته مع طبيبك.';

  @override
  String get progressSaved =>
      'تم حفظ تقدّمك. يمكنك المتابعة في أي وقت من الصفحة الرئيسية.';

  @override
  String get gtName => 'ننمو معًا';

  @override
  String get gtSubtitle => 'العلاج والتعلّم للوالدين';

  @override
  String get gtHeroBody =>
      'فيديوهات قصيرة وأنشطة منزلية خطوة بخطوة للسلوك والمهارات اليومية والتواصل.';

  @override
  String get gtSearchHint => 'ابحث في الدروس';

  @override
  String get gtHelpWith => 'بماذا تودّ المساعدة؟';

  @override
  String get gtExplore => 'تصفّح حسب المجال';

  @override
  String gtLessonCount(int videos, int guides) {
    return '$videos فيديو · $guides أدلة';
  }

  @override
  String get gtContinue => 'تابع المشاهدة';

  @override
  String gtResumeAt(String time) {
    return 'استئناف من $time';
  }

  @override
  String get gtRecent => 'شوهد مؤخرًا';

  @override
  String get gtSaved => 'المحفوظة';

  @override
  String get gtMyLearning => 'تعلّمي';

  @override
  String get gtChildAge => 'عمر طفلك';

  @override
  String get gtChildAgeHint =>
      'اختر فئة عمرية لرؤية الدروس المناسبة أولًا. لا تُؤخذ من نتائج الفحص.';

  @override
  String get gtAgeAll => 'كل الأعمار';

  @override
  String get gtAgeToddler => '1–3 سنوات';

  @override
  String get gtAgePreschool => '3–5 سنوات';

  @override
  String get gtAgeSchool => '5–7+ سنوات';

  @override
  String gtSuggestedFor(String age) {
    return 'مقترح لعمر $age';
  }

  @override
  String get gtCatBt => 'السلوك والتواصل العاطفي';

  @override
  String get gtCatOt => 'المهارات اليومية واللعب';

  @override
  String get gtCatSt => 'التواصل واللغة';

  @override
  String get gtCatBtClinical => 'العلاج السلوكي (BT)';

  @override
  String get gtCatOtClinical => 'العلاج الوظيفي (OT)';

  @override
  String get gtCatStClinical => 'علاج النطق واللغة (ST)';

  @override
  String get gtConcernCommunicate => 'مساعدة طفلي على التواصل';

  @override
  String get gtConcernRoutines => 'الروتين اليومي والاستقلالية';

  @override
  String get gtConcernFeelings => 'المشاعر القوية واللحظات الصعبة';

  @override
  String get gtConcernSensory => 'فهم الاحتياجات الحسية';

  @override
  String get gtConcernPlay => 'التعلّم من خلال اللعب';

  @override
  String get gtConcernHelp => 'متى أطلب المساعدة';

  @override
  String get gtVideo => 'فيديو';

  @override
  String get gtGuide => 'دليل نشاط';

  @override
  String get gtVideos => 'فيديوهات';

  @override
  String get gtGuides => 'أدلة الأنشطة';

  @override
  String get gtAudioEn => 'الإنجليزية';

  @override
  String get gtAudioUr => 'الأردية';

  @override
  String get gtAudioHiUr => 'الهندية/الأردية';

  @override
  String get gtAudioUnconfirmed => 'اللغة غير مؤكدة';

  @override
  String get gtSpokenIn => 'لغة الكلام';

  @override
  String get gtLessonText => 'نص الدروس';

  @override
  String get gtLessonTextNote =>
      'نص الدروس مكتوب بالإنجليزية والأردية. اللغات الأخرى غير متاحة بعد.';

  @override
  String get gtFilters => 'عوامل التصفية';

  @override
  String get gtClear => 'مسح';

  @override
  String get gtAll => 'الكل';

  @override
  String get gtArea => 'المجال';

  @override
  String get gtType => 'النوع';

  @override
  String get gtAudio => 'لغة الفيديو';

  @override
  String get gtAge => 'العمر';

  @override
  String get gtHelpTopic => 'المساعدة في';

  @override
  String get gtSavedOnly => 'المحفوظة فقط';

  @override
  String gtResults(int count) {
    return '$count درسًا';
  }

  @override
  String get gtNoResults => 'لم يتم العثور على دروس';

  @override
  String get gtNoResultsBody => 'جرّب كلمة أخرى أو امسح بعض عوامل التصفية.';

  @override
  String get gtSave => 'حفظ';

  @override
  String get gtUnsave => 'إزالة من المحفوظة';

  @override
  String get gtMarkDone => 'وضع علامة كمكتمل';

  @override
  String get gtDone => 'مكتمل';

  @override
  String get gtOpenYoutube => 'افتح في YouTube';

  @override
  String get gtPlay => 'تشغيل الفيديو';

  @override
  String get gtPlayNote => 'يُشغَّل من YouTube. لا يُحمَّل شيء حتى تضغط تشغيل.';

  @override
  String get gtOffline => 'يبدو أنك غير متصل';

  @override
  String get gtOfflineBody =>
      'تحتاج الفيديوهات إلى الإنترنت. أدلة الأنشطة المكتوبة تعمل بدونه.';

  @override
  String get gtRetry => 'حاول مرة أخرى';

  @override
  String get gtCantPlay => 'لا يمكن تشغيل هذا الفيديو هنا';

  @override
  String get gtCantPlayBody =>
      'لا يزال بإمكانك مشاهدته في تطبيق YouTube أو المتصفح.';

  @override
  String get gtAboutVideo => 'عن هذا الفيديو';

  @override
  String get gtMadeBy => 'من إعداد';

  @override
  String get gtOriginalTitle => 'العنوان الأصلي';

  @override
  String get gtSafety => 'السلامة';

  @override
  String get gtAtHome => 'يمكن للوالدين تجربة هذا في المنزل';

  @override
  String get gtSources => 'المصادر والإسناد';

  @override
  String get gtAttributionVideo =>
      'الملخّص من كتابة Grow Awareness. الفيديو ومحتواه ملك لصانعه.';

  @override
  String get gtAttributionGuide => 'مكتوب بكلماتنا استنادًا إلى المصادر أدناه.';

  @override
  String get gtReviewPending => 'لم يراجعه مختص سريري بعد';

  @override
  String get gtReviewBody =>
      'معلومات عامة وليست خطة علاج. اتّبع نصيحة طبيب طفلك أو المعالج.';

  @override
  String get gtDisclaimerTitle => 'يُرجى الملاحظة';

  @override
  String get gtDisclaimerBody =>
      'يدعم «ننمو معًا» التعلّم في المنزل. لا يشخّص ولا يحلّ محل التقييم أو العلاج من مختص مؤهّل. أوقف أي نشاط يزعج طفلك.';

  @override
  String get gtRelated => 'دروس ذات صلة';

  @override
  String get gtProgress => 'تقدّمك';

  @override
  String gtDoneOf(int done, int total) {
    return 'اكتمل $done من $total';
  }

  @override
  String get gtEmptySaved => 'لا شيء محفوظ بعد';

  @override
  String get gtEmptySavedBody =>
      'اضغط على الإشارة المرجعية في أي درس لحفظه هنا.';

  @override
  String get gtEmptyLearning => 'سيظهر تعلّمك هنا';

  @override
  String get gtEmptyLearningBody =>
      'افتح أي درس للبدء. يُحفظ كل شيء على هذا الهاتف فقط.';

  @override
  String get gtLoadError => 'تعذّر تحميل الدروس';

  @override
  String get gtLoadErrorBody => 'حاول مرة أخرى. إذا تكرّر ذلك، حدّث التطبيق.';

  @override
  String get gtStartHere => 'ابدأ هنا';

  @override
  String get gtHomeCardBody =>
      'فيديوهات وأنشطة منزلية للسلوك والمهارات اليومية والتواصل.';

  @override
  String get gtExternalLink => 'يُفتح خارج التطبيق';

  @override
  String get gtLinkFailed => 'تعذّر فتح الرابط';

  @override
  String get gtNext => 'المستوى التالي';

  @override
  String get gtBeginner => 'بداية جيدة';

  @override
  String get gtLevel => 'المستوى';

  @override
  String get gtClearLearning => 'مسح تقدّم التعلّم';
}
