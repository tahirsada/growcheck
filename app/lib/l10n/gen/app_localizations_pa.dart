// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get appName => 'Grow Awareness';

  @override
  String get appSubtitle => 'چائلڈ ڈویلپمنٹ چیک';

  @override
  String get chooseLanguage => 'اپنی بولی چنو';

  @override
  String get languageHint => 'تسی اینوں ترتیبات چ کدی وی تبدیل کر سکدے او۔';

  @override
  String get continueBtn => 'جاری رکھو';

  @override
  String get menu => 'مینو';

  @override
  String get home => 'گھار';

  @override
  String get history => 'تریخ';

  @override
  String get settings => 'ترتیبات';

  @override
  String get aboutAutism => 'آٹزم تے نیورو ڈائیورسٹی دے بارے چ';

  @override
  String get language => 'بولی';

  @override
  String get heroTitle => 'ابتدائی نشوونما تے آٹزم دی اسکریننگ';

  @override
  String get heroBody =>
      'مہینے توں 7+ سال دے بچیاں دے ماں پیو لئی اک نرم چیک ان۔ اپنے بچے دے بارے چ سادہ سوالاں دے جواب دیو تے واضح، مہربان رہنمائی حاصل کرو۔';

  @override
  String get startScreening => 'اسکریننگ شروع کرو';

  @override
  String get learnMore => 'ہور جانو';

  @override
  String get howItWorks => 'ایہ کیویں کم کردا اے';

  @override
  String get step1 => 'سانوں اپنے بچے دے بارے چ دسو';

  @override
  String get step2 => 'سوالاں دے جواب دیو، اک ویلے چ اک سیکشن';

  @override
  String get step3 => 'اپنے بچے دا نتیجہ ویکھو تے ایہدا کی مطلب اے';

  @override
  String get step4 => 'ٹپس، اگلے اقدامات تے اک پی ڈی ایف رپورٹ حاصل کرو';

  @override
  String get privacyTitle => 'تہاڈی رازداری';

  @override
  String get privacyBody =>
      'سب کجھ ایس فون تے ای رہندا اے۔ کجھ وی کدھرے نئیں گھلیا جاندا۔';

  @override
  String get disclaimerTitle => 'اہم';

  @override
  String get continueDraft => 'اسکریننگ جاری رکھو';

  @override
  String draftFor(String name) {
    return 'جاری اے: $name';
  }

  @override
  String startedOn(String date) {
    return 'شروع کیتا گیا $date';
  }

  @override
  String get childInfoTitle => 'تہاڈے بچے دے بارے چ';

  @override
  String get parentName => 'والدین یا سرپرست دا ناں';

  @override
  String get childName => 'بچے دا ناں (اختیاری)';

  @override
  String get childSex => 'بچے دا جنس (اختیاری)';

  @override
  String get boy => 'منڈا';

  @override
  String get girl => 'کڑی';

  @override
  String get sexOther => 'ہور';

  @override
  String get dateOfBirth => 'تاریخ پیدائش';

  @override
  String get day => 'دن';

  @override
  String get month => 'ماہ';

  @override
  String get year => 'سال';

  @override
  String ageMonths(String months) {
    return 'عمر: $months مہینے';
  }

  @override
  String ageGroupSelected(String group) {
    return 'سوالاں دا سیٹ: $group';
  }

  @override
  String get requiredField => 'مہربانی کر کے اس فیلڈ نو بھرو';

  @override
  String get chooseDob => 'مہربانی کرکے تاریخ پیدائش دا انتخاب کرو';

  @override
  String get tooYoung => 'ایہ چیک 12 مہینے توں شروع ہوندا اے۔';

  @override
  String get changeGroup => 'سوالاں دا سیٹ تبدیل کرو';

  @override
  String get next => 'اگلا';

  @override
  String get back => 'کنڈھ';

  @override
  String get finish => 'نتیجہ ویکھو';

  @override
  String sectionOf(String current, String total) {
    return '$total دا سیکشن $current';
  }

  @override
  String answeredCount(String answered, String total) {
    return '$answered $total دا جواب دتا گیا';
  }

  @override
  String questionsLeft(String count) {
    return '$count سوال باقی نیں';
  }

  @override
  String get pleaseAnswerAll =>
      'جاری رکھن لئی مہربانی کر کے ایس حصے چ سارے سوالاں دے جواب دیو۔';

  @override
  String get unanswered => 'ہلے تیکر کوئی جواب نئیں دتا گیا';

  @override
  String get example => 'مثال';

  @override
  String get note => 'نوٹ';

  @override
  String get backgroundFactor => 'پس منظر دا عنصر';

  @override
  String get generalHealth => 'عام صحت — آٹزم دے مخصوص نئیں';

  @override
  String get redFlagBadge => 'اہم نشانی';

  @override
  String questionOf(String current, String total) {
    return '$total دا سوال $current';
  }

  @override
  String get focusModeTitle => 'اک ویلے چ اک سوال';

  @override
  String get resultTitle => 'نتیجہ';

  @override
  String get zoneGreen => 'گرین زون';

  @override
  String get zoneGrey => 'گرے زون';

  @override
  String get zoneOrange => 'اورنج زون';

  @override
  String get zoneRed => 'ریڈ زون';

  @override
  String get autismSignsScore => 'سماجی تے مواصلاتی نشانیاں';

  @override
  String get milestonesScore => 'سنگ میل';

  @override
  String get healthCheck => 'ہیلتھ چیک';

  @override
  String get backgroundFactors => 'پچھوکڑ دے عوامل';

  @override
  String scoreOf(String score, String max) {
    return '$score دا $max';
  }

  @override
  String get lowerIsBetter => 'گھٹ سکور دا مطلب اے ویکھن لئی گھٹ نشانیاں۔';

  @override
  String get whyThisResult => 'ایہہ نتیجہ کیوں';

  @override
  String reasonBase(String score, String max) {
    return 'سیکشن بی-ای دی کلّ گنتی دی بنیاد تے: $score $max دا۔';
  }

  @override
  String get reasonMilestone =>
      '3 یا ایس توں ودھ سنگ میلاں دا جواب \"نہیں\" دتا گیا، اس لیی نتیجہ گھٹ توں گھٹ سنتری اے۔';

  @override
  String get reasonWorry =>
      'تسی آکھیا سی کہ تسی پریشان او، اس لیی نتیجہ گھٹ توں گھٹ گرے اے۔';

  @override
  String get reasonBackground =>
      'پس منظر دے عوامل نے نتیجہ نو گرے توں اورنج تک چُک دتا۔';

  @override
  String get reasonRegression =>
      'مہارتاں دے نقصان دی اطلاع دتی گئی سی، اس لی مہربانی کر کے ہن ڈاکٹر نوں ویکھو۔';

  @override
  String get sectionBreakdown => 'سیکشن دی ٹوٹ پھوٹ';

  @override
  String sectionLabel(String id) {
    return 'سیکشن $id';
  }

  @override
  String get importantSigns => 'ڈاکٹر نال گل بات کرن لئی اہم علامتاں';

  @override
  String get noRedFlags => 'کوئی اہم نشان نئیں سی لگیا۔';

  @override
  String get homeTips => 'تسی گھر وچ کی کر سکدے او';

  @override
  String get doctorChecklist => 'اپنے ڈاکٹر دے دورے دی تیاری کر رئے آں';

  @override
  String get recommendations => 'سفارشاں';

  @override
  String get nextSteps => 'اگلے قدم';

  @override
  String get rescreenTitle => 'دوبارہ چیک کرن دی تجویز دتی گئی';

  @override
  String rescreenGreen(String date) {
    return 'اگلے عمر دے مرحلے تے دوبارہ چیک کرو، $date دے آسے پاسے۔';
  }

  @override
  String rescreenGrey(String date) {
    return 'مہینے بعد دوبارہ چیک کرو، $date دے آسے پاسے۔';
  }

  @override
  String get rescreenDoctor =>
      'اپنے ڈاکٹر دے مشورے تے عمل کرو۔ تسی دورے دے بعد دوبارہ چیک کر سکدے او۔';

  @override
  String healthItemsFound(String count, String total) {
    return '$count of $total ڈاکٹر نال گل بات کرن لئی صحت دیاں شیواں';
  }

  @override
  String get noHealthItems => 'کوئی عام صحت دی شے نشان زد نئیں کیتی گئی۔';

  @override
  String backgroundItemsFound(String count) {
    return '$count نشان زد کیتے گئے پس منظر دے عوامل';
  }

  @override
  String get downloadPdf => 'پی ڈی ایف رپورٹ ڈاؤن لوڈ کرو';

  @override
  String get share => 'اشتراک';

  @override
  String get print => 'پرنٹ';

  @override
  String get delete => 'مکاؤ';

  @override
  String get savedToHistory => 'ہسٹری چ ​​خودبخود محفوظ کیتا گیا';

  @override
  String get pdfSaved => 'رپورٹ محفوظ ہو گئی';

  @override
  String pdfSavedTo(String path) {
    return 'محفوظ کیتا گیا: $path';
  }

  @override
  String get open => 'کھولو';

  @override
  String get close => 'بند کرو';

  @override
  String get pdfFailed =>
      'رپورٹ نئیں بنائی جا سکی۔ مہربانی کر کے فیر کوشش کرو۔';

  @override
  String get deleteConfirmTitle => 'ایہہ نتیجہ مٹاؤ؟';

  @override
  String get deleteConfirmBody => 'ایہہ واپس نئیں کیتا جا سکدا۔';

  @override
  String get cancel => 'منسوخ کرو';

  @override
  String get historyEmpty =>
      'ہلے تیکر کوئی اسکریننگ نئیں۔ مکمل اسکریننگ ایتھے خودبخود محفوظ ہو جاندی اے۔';

  @override
  String get allChildren => 'سارے بچے';

  @override
  String get groupByChild => 'بچے دے لحاظ نال گروپ';

  @override
  String get progressTitle => 'ویلے دے نال ترقی';

  @override
  String screeningsCount(String count) {
    return '$count اسکریننگ';
  }

  @override
  String get viewProgress => 'پیش رفت ویکھو';

  @override
  String get textSize => 'متن دا سائز';

  @override
  String get reduceMotion => 'حرکت نوں گھٹ کرو';

  @override
  String get reduceMotionHint => 'حرکت پذیری تے ٹرانزیشن بند کرو۔';

  @override
  String get focusMode => 'اک ویلے چ اک سوال';

  @override
  String get focusModeHint => 'ہر سکرین تے اک سوال وکھاؤ۔';

  @override
  String get clearData => 'سارے محفوظ کردہ ڈیٹا نو مٹا دیو';

  @override
  String get clearDataConfirm =>
      'ایس فون توں ساری ہسٹری تے ڈرافٹ ڈیلیٹ کر دیو؟';

  @override
  String get reportTitle => 'چائلڈ ڈویلپمنٹ اسکریننگ رپورٹ';

  @override
  String get reportDate => 'تریخ';

  @override
  String get reportChild => 'بال';

  @override
  String get reportParent => 'ماں پیو / سرپرست';

  @override
  String get reportAge => 'عمر';

  @override
  String get reportGroup => 'سوالاں دا سیٹ';

  @override
  String get reportLanguage => 'بولی';

  @override
  String get reportAnswers => 'سارے سوال تے جواب';

  @override
  String get reportQuestion => 'سوال';

  @override
  String get reportAnswer => 'جواب';

  @override
  String page(String current, String total) {
    return '$total دا صفحہ $current';
  }

  @override
  String get notProvided => 'فراہم نئیں کیتا گیا';

  @override
  String get generatedBy =>
      'اس آلے تے Grow Awareness دے ذریعہ تیار کیتا گیا اے۔ کوئی تشخیص نئیں۔';

  @override
  String get sourcesLabel => 'ذرائع';

  @override
  String years(String count) {
    return '$count سال';
  }

  @override
  String months(String count) {
    return '$count مہینے';
  }

  @override
  String get noName => 'بال';

  @override
  String get reportSex => 'جنس';

  @override
  String sectionHeading(String letter, String name) {
    return 'حصہ $letter: $name';
  }
}
