// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appName => 'گرو اویئرنس';

  @override
  String get appSubtitle => 'بچوں کی نشوونما کی جانچ';

  @override
  String get chooseLanguage => 'اپنی زبان منتخب کریں';

  @override
  String get languageHint => 'آپ اسے کسی بھی وقت سیٹنگز میں بدل سکتے ہیں۔';

  @override
  String get continueBtn => 'آگے بڑھیں';

  @override
  String get menu => 'مینو';

  @override
  String get home => 'ہوم';

  @override
  String get history => 'ریکارڈ';

  @override
  String get settings => 'سیٹنگز';

  @override
  String get aboutAutism => 'آٹزم اور دماغی تنوع کے بارے میں';

  @override
  String get language => 'زبان';

  @override
  String get heroTitle => 'ابتدائی نشوونما اور آٹزم کی جانچ';

  @override
  String get heroBody =>
      '12 ماہ سے 7 سال اور اس سے بڑے بچوں کے والدین کے لیے ایک آسان جانچ۔ اپنے بچے کے بارے میں آسان سوالات کے جواب دیں اور واضح، نرم رہنمائی حاصل کریں۔';

  @override
  String get startScreening => 'جانچ شروع کریں';

  @override
  String get learnMore => 'مزید جانیں';

  @override
  String get howItWorks => 'یہ کیسے کام کرتی ہے';

  @override
  String get step1 => 'اپنے بچے کے بارے میں بتائیں';

  @override
  String get step2 => 'ایک ایک حصہ کر کے سوالات کے جواب دیں';

  @override
  String get step3 => 'بچے کا نتیجہ اور اس کا مطلب دیکھیں';

  @override
  String get step4 => 'مشورے، اگلے اقدامات اور پی ڈی ایف رپورٹ حاصل کریں';

  @override
  String get privacyTitle => 'آپ کی رازداری';

  @override
  String get privacyBody =>
      'سب کچھ اسی فون میں رہتا ہے۔ کچھ بھی کہیں نہیں بھیجا جاتا۔';

  @override
  String get disclaimerTitle => 'اہم بات';

  @override
  String get continueDraft => 'جانچ جاری رکھیں';

  @override
  String draftFor(String name) {
    return 'جاری ہے: $name';
  }

  @override
  String startedOn(String date) {
    return 'شروع کی: $date';
  }

  @override
  String get childInfoTitle => 'آپ کے بچے کے بارے میں';

  @override
  String get parentName => 'والدین یا سرپرست کا نام';

  @override
  String get childName => 'بچے کا نام (اختیاری)';

  @override
  String get childSex => 'بچے کی جنس (اختیاری)';

  @override
  String get boy => 'لڑکا';

  @override
  String get girl => 'لڑکی';

  @override
  String get sexOther => 'دیگر';

  @override
  String get dateOfBirth => 'تاریخِ پیدائش';

  @override
  String get day => 'دن';

  @override
  String get month => 'مہینہ';

  @override
  String get year => 'سال';

  @override
  String ageMonths(String months) {
    return 'عمر: $months ماہ';
  }

  @override
  String ageGroupSelected(String group) {
    return 'سوالات کا سیٹ: $group';
  }

  @override
  String get requiredField => 'براہِ کرم یہ خانہ پُر کریں';

  @override
  String get chooseDob => 'براہِ کرم تاریخِ پیدائش منتخب کریں';

  @override
  String get tooYoung => 'یہ جانچ 12 ماہ کی عمر سے شروع ہوتی ہے۔';

  @override
  String get changeGroup => 'سوالات کا سیٹ بدلیں';

  @override
  String get next => 'اگلا';

  @override
  String get back => 'پیچھے';

  @override
  String get finish => 'نتیجہ دیکھیں';

  @override
  String sectionOf(String current, String total) {
    return 'حصہ $current از $total';
  }

  @override
  String answeredCount(String answered, String total) {
    return '$total میں سے $answered کے جواب دیے';
  }

  @override
  String questionsLeft(String count) {
    return '$count سوالات باقی';
  }

  @override
  String get pleaseAnswerAll =>
      'آگے بڑھنے کے لیے اس حصے کے تمام سوالات کے جواب دیں۔';

  @override
  String get unanswered => 'ابھی جواب نہیں دیا';

  @override
  String get example => 'مثال';

  @override
  String get note => 'نوٹ';

  @override
  String get backgroundFactor => 'پس منظر کی بات';

  @override
  String get generalHealth => 'عام صحت — آٹزم سے مخصوص نہیں';

  @override
  String get redFlagBadge => 'اہم علامت';

  @override
  String questionOf(String current, String total) {
    return 'سوال $current از $total';
  }

  @override
  String get focusModeTitle => 'ایک وقت میں ایک سوال';

  @override
  String get resultTitle => 'نتیجہ';

  @override
  String get zoneGreen => 'سبز زون';

  @override
  String get zoneGrey => 'سرمئی زون';

  @override
  String get zoneOrange => 'نارنجی زون';

  @override
  String get zoneRed => 'سرخ زون';

  @override
  String get autismSignsScore => 'میل جول اور بات چیت کی علامات';

  @override
  String get milestonesScore => 'نشوونما کے سنگِ میل';

  @override
  String get healthCheck => 'صحت کی جانچ';

  @override
  String get backgroundFactors => 'پس منظر کی باتیں';

  @override
  String scoreOf(String score, String max) {
    return '$max میں سے $score';
  }

  @override
  String get lowerIsBetter => 'کم اسکور کا مطلب ہے دیکھنے کے لیے کم علامات۔';

  @override
  String get whyThisResult => 'یہ نتیجہ کیوں';

  @override
  String reasonBase(String score, String max) {
    return 'حصہ ب سے ہ تک کے کل اسکور کی بنیاد پر: $max میں سے $score۔';
  }

  @override
  String get reasonMilestone =>
      '3 یا زیادہ سنگِ میل کے جواب ”نہیں“ تھے، اس لیے نتیجہ کم از کم نارنجی ہے۔';

  @override
  String get reasonWorry =>
      'آپ نے بتایا کہ آپ کو فکر ہے، اس لیے نتیجہ کم از کم سرمئی ہے۔';

  @override
  String get reasonBackground =>
      'پس منظر کی باتوں کی وجہ سے نتیجہ سرمئی سے نارنجی ہو گیا۔';

  @override
  String get reasonRegression =>
      'مہارتوں کے ختم ہونے کا بتایا گیا ہے، اس لیے براہِ کرم ابھی ڈاکٹر کو دکھائیں۔';

  @override
  String get sectionBreakdown => 'حصہ وار تفصیل';

  @override
  String sectionLabel(String id) {
    return 'حصہ $id';
  }

  @override
  String get importantSigns => 'اہم علامات جن پر ڈاکٹر سے بات کریں';

  @override
  String get noRedFlags => 'کوئی اہم علامت نشان زد نہیں کی گئی۔';

  @override
  String get homeTips => 'آپ گھر پر کیا کر سکتے ہیں';

  @override
  String get doctorChecklist => 'ڈاکٹر سے ملاقات کی تیاری';

  @override
  String get recommendations => 'مشورے';

  @override
  String get nextSteps => 'اگلے اقدامات';

  @override
  String get rescreenTitle => 'دوبارہ جانچ کی تجویز';

  @override
  String rescreenGreen(String date) {
    return 'اگلی عمر کے مرحلے پر، تقریباً $date کو دوبارہ جانچ کریں۔';
  }

  @override
  String rescreenGrey(String date) {
    return '3 ماہ بعد، تقریباً $date کو دوبارہ جانچ کریں۔';
  }

  @override
  String get rescreenDoctor =>
      'اپنے ڈاکٹر کے مشورے پر عمل کریں۔ ملاقات کے بعد آپ دوبارہ جانچ کر سکتے ہیں۔';

  @override
  String healthItemsFound(String count, String total) {
    return 'صحت کی $total میں سے $count باتیں جن پر ڈاکٹر سے بات کریں';
  }

  @override
  String get noHealthItems => 'عام صحت کی کوئی بات نشان زد نہیں کی گئی۔';

  @override
  String backgroundItemsFound(String count) {
    return 'پس منظر کی $count باتیں نشان زد کی گئیں';
  }

  @override
  String get downloadPdf => 'پی ڈی ایف رپورٹ ڈاؤن لوڈ کریں';

  @override
  String get share => 'شیئر کریں';

  @override
  String get print => 'پرنٹ کریں';

  @override
  String get delete => 'حذف کریں';

  @override
  String get savedToHistory => 'خود بخود ریکارڈ میں محفوظ ہو گیا';

  @override
  String get pdfSaved => 'رپورٹ محفوظ ہو گئی';

  @override
  String pdfSavedTo(String path) {
    return 'یہاں محفوظ کی گئی: $path';
  }

  @override
  String get open => 'کھولیں';

  @override
  String get close => 'بند کریں';

  @override
  String get pdfFailed => 'رپورٹ نہیں بن سکی۔ براہِ کرم دوبارہ کوشش کریں۔';

  @override
  String get deleteConfirmTitle => 'کیا یہ نتیجہ حذف کر دیں؟';

  @override
  String get deleteConfirmBody => 'یہ واپس نہیں ہو سکے گا۔';

  @override
  String get cancel => 'منسوخ';

  @override
  String get historyEmpty =>
      'ابھی کوئی جانچ نہیں ہوئی۔ مکمل ہونے والی جانچ خود بخود یہاں محفوظ ہو جاتی ہے۔';

  @override
  String get allChildren => 'تمام بچے';

  @override
  String get groupByChild => 'بچوں کے لحاظ سے';

  @override
  String get progressTitle => 'وقت کے ساتھ پیش رفت';

  @override
  String screeningsCount(String count) {
    return '$count جانچیں';
  }

  @override
  String get viewProgress => 'پیش رفت دیکھیں';

  @override
  String get textSize => 'لکھائی کا سائز';

  @override
  String get reduceMotion => 'حرکت کم کریں';

  @override
  String get reduceMotionHint => 'اینیمیشن اور ٹرانزیشن بند کریں۔';

  @override
  String get focusMode => 'ایک وقت میں ایک سوال';

  @override
  String get focusModeHint => 'ہر اسکرین پر صرف ایک سوال دکھائیں۔';

  @override
  String get clearData => 'تمام محفوظ ڈیٹا حذف کریں';

  @override
  String get clearDataConfirm =>
      'کیا اس فون سے تمام ریکارڈ اور نامکمل جانچیں حذف کر دیں؟';

  @override
  String get reportTitle => 'بچے کی نشوونما کی جانچ کی رپورٹ';

  @override
  String get reportDate => 'تاریخ';

  @override
  String get reportChild => 'بچہ';

  @override
  String get reportParent => 'والدین / سرپرست';

  @override
  String get reportAge => 'عمر';

  @override
  String get reportGroup => 'سوالات کا سیٹ';

  @override
  String get reportLanguage => 'زبان';

  @override
  String get reportAnswers => 'تمام سوالات اور جوابات';

  @override
  String get reportQuestion => 'سوال';

  @override
  String get reportAnswer => 'جواب';

  @override
  String page(String current, String total) {
    return 'صفحہ $current از $total';
  }

  @override
  String get notProvided => 'نہیں بتایا گیا';

  @override
  String get generatedBy =>
      'یہ رپورٹ اسی فون پر گرو اویئرنس نے بنائی۔ یہ تشخیص نہیں ہے۔';

  @override
  String get sourcesLabel => 'حوالہ جات';

  @override
  String years(String count) {
    return '$count سال';
  }

  @override
  String months(String count) {
    return '$count ماہ';
  }

  @override
  String get noName => 'بچہ';

  @override
  String get reportSex => 'جنس';

  @override
  String sectionHeading(String letter, String name) {
    return 'حصہ $letter: $name';
  }

  @override
  String get onbTitle1 => 'ہر سنگِ میل اہم ہے';

  @override
  String get onbBody1 => 'اپنے بچے کی نشوونما کو زیادہ اعتماد کے ساتھ سمجھیں۔';

  @override
  String get onbTitle2 => 'اپنے بچے کو بہتر سمجھیں';

  @override
  String get onbBody2 =>
      'ایک آسان، رہنمائی والے طریقے سے عمر کے مطابق نشوونما کے سوالات دیکھیں۔';

  @override
  String get onbTitle3 => 'اعتماد کے ساتھ اگلا قدم اٹھائیں';

  @override
  String get onbBody3 =>
      'آسانی سے سمجھ آنے والے نتائج حاصل کریں، اور ضرورت ہو تو ماہر سے مدد لینے کی رہنمائی بھی۔';

  @override
  String get skip => 'چھوڑیں';

  @override
  String get getStarted => 'شروع کریں';

  @override
  String get onbDisclaimer =>
      'گرو اویئرنس والدین کے لیے جانچ کا ایک ذریعہ ہے۔ یہ تشخیص نہیں کرتی۔';

  @override
  String get guidedBy => 'ماہرین کی نگرانی میں تیار کردہ';

  @override
  String get homeHeadline => 'ہر سنگِ میل اہم ہے۔';

  @override
  String get homeSubline => 'اپنے بچے کی نشوونما کو قدم بہ قدم سمجھیں۔';

  @override
  String get startDevScreening => 'نشوونما کی جانچ شروع کریں';

  @override
  String get ageRangeChip => '12 ماہ – 7+ سال';

  @override
  String get durationChip => 'تقریباً 10 منٹ';

  @override
  String get privateChip => 'آپ کے فون میں ہی رہتا ہے';

  @override
  String get latestCheck => 'تازہ ترین جانچ';

  @override
  String get viewAll => 'سب دیکھیں';

  @override
  String get learn => 'معلومات';

  @override
  String get learnTeaserBody =>
      'آٹزم، نشوونما اور مدد کب لینی چاہیے، اس بارے میں واضح اور نرم معلومات۔';

  @override
  String get read => 'پڑھیں';

  @override
  String get continueWhereLeft => 'جہاں چھوڑا تھا وہیں سے جاری رکھیں';

  @override
  String get childInfoIntro =>
      'چند معلومات سے ہم آپ کے بچے کی عمر کے مطابق صحیح سوالات چنتے ہیں۔';

  @override
  String get privacyShort =>
      'صرف اسی فون میں محفوظ۔ کچھ بھی کہیں نہیں بھیجا جاتا۔';

  @override
  String get accessibility => 'رسائی کی سہولیات';

  @override
  String get dataSection => 'آپ کا ڈیٹا';

  @override
  String get historyEmptyTitle => 'ابھی کوئی جانچ نہیں';

  @override
  String get textPreview => 'متن اس طرح نظر آئے گا۔';

  @override
  String get resultScale => 'نتیجے کا پیمانہ';

  @override
  String get yourReport => 'آپ کی رپورٹ';

  @override
  String get yourReportBody =>
      'رکھنے، پرنٹ کرنے یا ڈاکٹر کو دکھانے کے لیے پی ڈی ایف ڈاؤن لوڈ کریں۔';

  @override
  String get progressSaved =>
      'پیش رفت محفوظ ہو گئی۔ آپ ہوم سے کسی بھی وقت جاری رکھ سکتے ہیں۔';
}
