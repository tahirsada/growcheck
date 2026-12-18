// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Grow Awareness';

  @override
  String get appSubtitle => 'Child Development Check';

  @override
  String get chooseLanguage => 'Choose your language';

  @override
  String get languageHint => 'You can change this any time in Settings.';

  @override
  String get continueBtn => 'Continue';

  @override
  String get menu => 'Menu';

  @override
  String get home => 'Home';

  @override
  String get history => 'History';

  @override
  String get settings => 'Settings';

  @override
  String get aboutAutism => 'About autism & neurodiversity';

  @override
  String get language => 'Language';

  @override
  String get heroTitle => 'Early development & autism screening';

  @override
  String get heroBody =>
      'A gentle check-in for parents of children aged 12 months to 7+ years. Answer simple questions about your child and get clear, kind guidance.';

  @override
  String get startScreening => 'Start screening';

  @override
  String get learnMore => 'Learn more';

  @override
  String get howItWorks => 'How it works';

  @override
  String get step1 => 'Tell us about your child';

  @override
  String get step2 => 'Answer questions, one section at a time';

  @override
  String get step3 => 'See your child\'s result and what it means';

  @override
  String get step4 => 'Get tips, next steps and a PDF report';

  @override
  String get privacyTitle => 'Your privacy';

  @override
  String get privacyBody =>
      'Everything stays on this phone. Nothing is sent anywhere.';

  @override
  String get disclaimerTitle => 'Important';

  @override
  String get continueDraft => 'Continue screening';

  @override
  String draftFor(String name) {
    return 'In progress: $name';
  }

  @override
  String startedOn(String date) {
    return 'Started $date';
  }

  @override
  String get childInfoTitle => 'About your child';

  @override
  String get parentName => 'Parent or guardian name';

  @override
  String get childName => 'Child\'s name (optional)';

  @override
  String get childSex => 'Child\'s sex (optional)';

  @override
  String get boy => 'Boy';

  @override
  String get girl => 'Girl';

  @override
  String get sexOther => 'Other';

  @override
  String get dateOfBirth => 'Date of birth';

  @override
  String get day => 'Day';

  @override
  String get month => 'Month';

  @override
  String get year => 'Year';

  @override
  String ageMonths(String months) {
    return 'Age: $months months';
  }

  @override
  String ageGroupSelected(String group) {
    return 'Question set: $group';
  }

  @override
  String get requiredField => 'Please fill in this field';

  @override
  String get chooseDob => 'Please choose the date of birth';

  @override
  String get tooYoung => 'This check starts at 12 months.';

  @override
  String get changeGroup => 'Change question set';

  @override
  String get next => 'Next';

  @override
  String get back => 'Back';

  @override
  String get finish => 'See result';

  @override
  String sectionOf(String current, String total) {
    return 'Section $current of $total';
  }

  @override
  String answeredCount(String answered, String total) {
    return '$answered of $total answered';
  }

  @override
  String questionsLeft(String count) {
    return '$count questions left';
  }

  @override
  String get pleaseAnswerAll =>
      'Please answer all questions in this section to continue.';

  @override
  String get unanswered => 'Not answered yet';

  @override
  String get example => 'Example';

  @override
  String get note => 'Note';

  @override
  String get backgroundFactor => 'Background factor';

  @override
  String get generalHealth => 'General health — not autism-specific';

  @override
  String get redFlagBadge => 'Important sign';

  @override
  String questionOf(String current, String total) {
    return 'Question $current of $total';
  }

  @override
  String get focusModeTitle => 'One question at a time';

  @override
  String get resultTitle => 'Result';

  @override
  String get zoneGreen => 'Green zone';

  @override
  String get zoneGrey => 'Grey zone';

  @override
  String get zoneOrange => 'Orange zone';

  @override
  String get zoneRed => 'Red zone';

  @override
  String get autismSignsScore => 'Social & communication signs';

  @override
  String get milestonesScore => 'Milestones';

  @override
  String get healthCheck => 'Health check';

  @override
  String get backgroundFactors => 'Background factors';

  @override
  String scoreOf(String score, String max) {
    return '$score of $max';
  }

  @override
  String get lowerIsBetter => 'Lower scores mean fewer signs to look at.';

  @override
  String get whyThisResult => 'Why this result';

  @override
  String reasonBase(String score, String max) {
    return 'Based on the total of Sections B–E: $score of $max.';
  }

  @override
  String get reasonMilestone =>
      '3 or more milestones were answered “No”, so the result is at least Orange.';

  @override
  String get reasonWorry =>
      'You said you are worried, so the result is at least Grey.';

  @override
  String get reasonBackground =>
      'Background factors lifted the result from Grey to Orange.';

  @override
  String get reasonRegression =>
      'Loss of skills was reported, so please see a doctor now.';

  @override
  String get sectionBreakdown => 'Section breakdown';

  @override
  String sectionLabel(String id) {
    return 'Section $id';
  }

  @override
  String get importantSigns => 'Important signs to discuss with a doctor';

  @override
  String get noRedFlags => 'No important signs were marked.';

  @override
  String get homeTips => 'What you can do at home';

  @override
  String get doctorChecklist => 'Preparing for your doctor visit';

  @override
  String get recommendations => 'Recommendations';

  @override
  String get nextSteps => 'Next steps';

  @override
  String get rescreenTitle => 'Suggested re-check';

  @override
  String rescreenGreen(String date) {
    return 'Check again at the next age stage, around $date.';
  }

  @override
  String rescreenGrey(String date) {
    return 'Check again in 3 months, around $date.';
  }

  @override
  String get rescreenDoctor =>
      'Follow your doctor\'s advice. You can check again after the visit.';

  @override
  String healthItemsFound(String count, String total) {
    return '$count of $total health items to discuss with a doctor';
  }

  @override
  String get noHealthItems => 'No general health items were marked.';

  @override
  String backgroundItemsFound(String count) {
    return '$count background factors marked';
  }

  @override
  String get downloadPdf => 'Download PDF report';

  @override
  String get share => 'Share';

  @override
  String get print => 'Print';

  @override
  String get delete => 'Delete';

  @override
  String get savedToHistory => 'Saved to History automatically';

  @override
  String get pdfSaved => 'Report saved';

  @override
  String pdfSavedTo(String path) {
    return 'Saved to: $path';
  }

  @override
  String get open => 'Open';

  @override
  String get close => 'Close';

  @override
  String get pdfFailed => 'Could not create the report. Please try again.';

  @override
  String get deleteConfirmTitle => 'Delete this result?';

  @override
  String get deleteConfirmBody => 'This cannot be undone.';

  @override
  String get cancel => 'Cancel';

  @override
  String get historyEmpty =>
      'No screenings yet. Completed screenings are saved here automatically.';

  @override
  String get allChildren => 'All children';

  @override
  String get groupByChild => 'Group by child';

  @override
  String get progressTitle => 'Progress over time';

  @override
  String screeningsCount(String count) {
    return '$count screenings';
  }

  @override
  String get viewProgress => 'View progress';

  @override
  String get textSize => 'Text size';

  @override
  String get reduceMotion => 'Reduce motion';

  @override
  String get reduceMotionHint => 'Turn off animations and transitions.';

  @override
  String get focusMode => 'One question at a time';

  @override
  String get focusModeHint => 'Show a single question on each screen.';

  @override
  String get clearData => 'Delete all saved data';

  @override
  String get clearDataConfirm =>
      'Delete all history and drafts from this phone?';

  @override
  String get reportTitle => 'Child Development Screening Report';

  @override
  String get reportDate => 'Date';

  @override
  String get reportChild => 'Child';

  @override
  String get reportParent => 'Parent / guardian';

  @override
  String get reportAge => 'Age';

  @override
  String get reportGroup => 'Question set';

  @override
  String get reportLanguage => 'Language';

  @override
  String get reportAnswers => 'All questions and answers';

  @override
  String get reportQuestion => 'Question';

  @override
  String get reportAnswer => 'Answer';

  @override
  String page(String current, String total) {
    return 'Page $current of $total';
  }

  @override
  String get notProvided => 'Not provided';

  @override
  String get generatedBy =>
      'Generated by Grow Awareness on this device. Not a diagnosis.';

  @override
  String get sourcesLabel => 'Sources';

  @override
  String years(String count) {
    return '$count years';
  }

  @override
  String months(String count) {
    return '$count months';
  }

  @override
  String get noName => 'Child';

  @override
  String get reportSex => 'Sex';

  @override
  String sectionHeading(String letter, String name) {
    return 'Section $letter: $name';
  }

  @override
  String get onbTitle1 => 'Every milestone matters';

  @override
  String get onbBody1 =>
      'Understand your child\'s development with greater confidence.';

  @override
  String get onbTitle2 => 'Understand your child better';

  @override
  String get onbBody2 =>
      'Explore age-appropriate developmental questions through a simple guided experience.';

  @override
  String get onbTitle3 => 'Take the next step with confidence';

  @override
  String get onbBody3 =>
      'Receive understandable screening results and guidance on seeking professional support when needed.';

  @override
  String get skip => 'Skip';

  @override
  String get getStarted => 'Get started';

  @override
  String get onbDisclaimer =>
      'Grow Awareness is a screening aid for parents. It does not give a diagnosis.';

  @override
  String get guidedBy => 'Developed under expert supervision';

  @override
  String get homeHeadline => 'Every milestone matters.';

  @override
  String get homeSubline =>
      'Understand your child\'s development, one step at a time.';

  @override
  String get startDevScreening => 'Start developmental screening';

  @override
  String get ageRangeChip => '12 months – 7+ years';

  @override
  String get durationChip => 'About 10 minutes';

  @override
  String get privateChip => 'Stays on your phone';

  @override
  String get latestCheck => 'Latest screening';

  @override
  String get viewAll => 'View all';

  @override
  String get learn => 'Learn';

  @override
  String get learnTeaserBody =>
      'Clear, kind information about autism, development and when to seek support.';

  @override
  String get read => 'Read';

  @override
  String get continueWhereLeft => 'Continue where you left off';

  @override
  String get childInfoIntro =>
      'A few details help us choose the right questions for your child\'s age.';

  @override
  String get privacyShort =>
      'Saved only on this phone. Nothing is sent anywhere.';

  @override
  String get accessibility => 'Accessibility';

  @override
  String get dataSection => 'Your data';

  @override
  String get historyEmptyTitle => 'No screenings yet';

  @override
  String get textPreview => 'This is how text will look.';

  @override
  String get resultScale => 'Result scale';

  @override
  String get yourReport => 'Your report';

  @override
  String get yourReportBody =>
      'Download a PDF to keep, print or share with your doctor.';

  @override
  String get progressSaved =>
      'Progress saved. You can continue any time from Home.';
}
