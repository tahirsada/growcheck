import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_ps.dart';
import 'app_localizations_sd.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('hi'),
    Locale('pa'),
    Locale('ps'),
    Locale('sd'),
    Locale('ur'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Grow Awareness'**
  String get appName;

  /// No description provided for @appSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Child Development Check'**
  String get appSubtitle;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseLanguage;

  /// No description provided for @languageHint.
  ///
  /// In en, this message translates to:
  /// **'You can change this any time in Settings.'**
  String get languageHint;

  /// No description provided for @continueBtn.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueBtn;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @aboutAutism.
  ///
  /// In en, this message translates to:
  /// **'About autism & neurodiversity'**
  String get aboutAutism;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @heroTitle.
  ///
  /// In en, this message translates to:
  /// **'Early development & autism screening'**
  String get heroTitle;

  /// No description provided for @heroBody.
  ///
  /// In en, this message translates to:
  /// **'A gentle check-in for parents of children aged 12 months to 7+ years. Answer simple questions about your child and get clear, kind guidance.'**
  String get heroBody;

  /// No description provided for @startScreening.
  ///
  /// In en, this message translates to:
  /// **'Start screening'**
  String get startScreening;

  /// No description provided for @learnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get learnMore;

  /// No description provided for @howItWorks.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get howItWorks;

  /// No description provided for @step1.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your child'**
  String get step1;

  /// No description provided for @step2.
  ///
  /// In en, this message translates to:
  /// **'Answer questions, one section at a time'**
  String get step2;

  /// No description provided for @step3.
  ///
  /// In en, this message translates to:
  /// **'See your child\'s result and what it means'**
  String get step3;

  /// No description provided for @step4.
  ///
  /// In en, this message translates to:
  /// **'Get tips, next steps and a PDF report'**
  String get step4;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your privacy'**
  String get privacyTitle;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'Everything stays on this phone. Nothing is sent anywhere.'**
  String get privacyBody;

  /// No description provided for @disclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Important'**
  String get disclaimerTitle;

  /// No description provided for @continueDraft.
  ///
  /// In en, this message translates to:
  /// **'Continue screening'**
  String get continueDraft;

  /// No description provided for @draftFor.
  ///
  /// In en, this message translates to:
  /// **'In progress: {name}'**
  String draftFor(String name);

  /// No description provided for @startedOn.
  ///
  /// In en, this message translates to:
  /// **'Started {date}'**
  String startedOn(String date);

  /// No description provided for @childInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'About your child'**
  String get childInfoTitle;

  /// No description provided for @parentName.
  ///
  /// In en, this message translates to:
  /// **'Parent or guardian name'**
  String get parentName;

  /// No description provided for @childName.
  ///
  /// In en, this message translates to:
  /// **'Child\'s name (optional)'**
  String get childName;

  /// No description provided for @childSex.
  ///
  /// In en, this message translates to:
  /// **'Child\'s sex (optional)'**
  String get childSex;

  /// No description provided for @boy.
  ///
  /// In en, this message translates to:
  /// **'Boy'**
  String get boy;

  /// No description provided for @girl.
  ///
  /// In en, this message translates to:
  /// **'Girl'**
  String get girl;

  /// No description provided for @sexOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get sexOther;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirth;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @ageMonths.
  ///
  /// In en, this message translates to:
  /// **'Age: {months} months'**
  String ageMonths(String months);

  /// No description provided for @ageGroupSelected.
  ///
  /// In en, this message translates to:
  /// **'Question set: {group}'**
  String ageGroupSelected(String group);

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Please fill in this field'**
  String get requiredField;

  /// No description provided for @chooseDob.
  ///
  /// In en, this message translates to:
  /// **'Please choose the date of birth'**
  String get chooseDob;

  /// No description provided for @tooYoung.
  ///
  /// In en, this message translates to:
  /// **'This check starts at 12 months.'**
  String get tooYoung;

  /// No description provided for @changeGroup.
  ///
  /// In en, this message translates to:
  /// **'Change question set'**
  String get changeGroup;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'See result'**
  String get finish;

  /// No description provided for @sectionOf.
  ///
  /// In en, this message translates to:
  /// **'Section {current} of {total}'**
  String sectionOf(String current, String total);

  /// No description provided for @answeredCount.
  ///
  /// In en, this message translates to:
  /// **'{answered} of {total} answered'**
  String answeredCount(String answered, String total);

  /// No description provided for @questionsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} questions left'**
  String questionsLeft(String count);

  /// No description provided for @pleaseAnswerAll.
  ///
  /// In en, this message translates to:
  /// **'Please answer all questions in this section to continue.'**
  String get pleaseAnswerAll;

  /// No description provided for @unanswered.
  ///
  /// In en, this message translates to:
  /// **'Not answered yet'**
  String get unanswered;

  /// No description provided for @example.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get example;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @backgroundFactor.
  ///
  /// In en, this message translates to:
  /// **'Background factor'**
  String get backgroundFactor;

  /// No description provided for @generalHealth.
  ///
  /// In en, this message translates to:
  /// **'General health — not autism-specific'**
  String get generalHealth;

  /// No description provided for @redFlagBadge.
  ///
  /// In en, this message translates to:
  /// **'Important sign'**
  String get redFlagBadge;

  /// No description provided for @questionOf.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String questionOf(String current, String total);

  /// No description provided for @focusModeTitle.
  ///
  /// In en, this message translates to:
  /// **'One question at a time'**
  String get focusModeTitle;

  /// No description provided for @resultTitle.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get resultTitle;

  /// No description provided for @zoneGreen.
  ///
  /// In en, this message translates to:
  /// **'Green zone'**
  String get zoneGreen;

  /// No description provided for @zoneGrey.
  ///
  /// In en, this message translates to:
  /// **'Grey zone'**
  String get zoneGrey;

  /// No description provided for @zoneOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange zone'**
  String get zoneOrange;

  /// No description provided for @zoneRed.
  ///
  /// In en, this message translates to:
  /// **'Red zone'**
  String get zoneRed;

  /// No description provided for @autismSignsScore.
  ///
  /// In en, this message translates to:
  /// **'Social & communication signs'**
  String get autismSignsScore;

  /// No description provided for @milestonesScore.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get milestonesScore;

  /// No description provided for @healthCheck.
  ///
  /// In en, this message translates to:
  /// **'Health check'**
  String get healthCheck;

  /// No description provided for @backgroundFactors.
  ///
  /// In en, this message translates to:
  /// **'Background factors'**
  String get backgroundFactors;

  /// No description provided for @scoreOf.
  ///
  /// In en, this message translates to:
  /// **'{score} of {max}'**
  String scoreOf(String score, String max);

  /// No description provided for @lowerIsBetter.
  ///
  /// In en, this message translates to:
  /// **'Lower scores mean fewer signs to look at.'**
  String get lowerIsBetter;

  /// No description provided for @whyThisResult.
  ///
  /// In en, this message translates to:
  /// **'Why this result'**
  String get whyThisResult;

  /// No description provided for @reasonBase.
  ///
  /// In en, this message translates to:
  /// **'Based on the total of Sections B–E: {score} of {max}.'**
  String reasonBase(String score, String max);

  /// No description provided for @reasonMilestone.
  ///
  /// In en, this message translates to:
  /// **'3 or more milestones were answered “No”, so the result is at least Orange.'**
  String get reasonMilestone;

  /// No description provided for @reasonWorry.
  ///
  /// In en, this message translates to:
  /// **'You said you are worried, so the result is at least Grey.'**
  String get reasonWorry;

  /// No description provided for @reasonBackground.
  ///
  /// In en, this message translates to:
  /// **'Background factors lifted the result from Grey to Orange.'**
  String get reasonBackground;

  /// No description provided for @reasonRegression.
  ///
  /// In en, this message translates to:
  /// **'Loss of skills was reported, so please see a doctor now.'**
  String get reasonRegression;

  /// No description provided for @sectionBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Section breakdown'**
  String get sectionBreakdown;

  /// No description provided for @sectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Section {id}'**
  String sectionLabel(String id);

  /// No description provided for @importantSigns.
  ///
  /// In en, this message translates to:
  /// **'Important signs to discuss with a doctor'**
  String get importantSigns;

  /// No description provided for @noRedFlags.
  ///
  /// In en, this message translates to:
  /// **'No important signs were marked.'**
  String get noRedFlags;

  /// No description provided for @homeTips.
  ///
  /// In en, this message translates to:
  /// **'What you can do at home'**
  String get homeTips;

  /// No description provided for @doctorChecklist.
  ///
  /// In en, this message translates to:
  /// **'Preparing for your doctor visit'**
  String get doctorChecklist;

  /// No description provided for @recommendations.
  ///
  /// In en, this message translates to:
  /// **'Recommendations'**
  String get recommendations;

  /// No description provided for @nextSteps.
  ///
  /// In en, this message translates to:
  /// **'Next steps'**
  String get nextSteps;

  /// No description provided for @rescreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggested re-check'**
  String get rescreenTitle;

  /// No description provided for @rescreenGreen.
  ///
  /// In en, this message translates to:
  /// **'Check again at the next age stage, around {date}.'**
  String rescreenGreen(String date);

  /// No description provided for @rescreenGrey.
  ///
  /// In en, this message translates to:
  /// **'Check again in 3 months, around {date}.'**
  String rescreenGrey(String date);

  /// No description provided for @rescreenDoctor.
  ///
  /// In en, this message translates to:
  /// **'Follow your doctor\'s advice. You can check again after the visit.'**
  String get rescreenDoctor;

  /// No description provided for @healthItemsFound.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} health items to discuss with a doctor'**
  String healthItemsFound(String count, String total);

  /// No description provided for @noHealthItems.
  ///
  /// In en, this message translates to:
  /// **'No general health items were marked.'**
  String get noHealthItems;

  /// No description provided for @backgroundItemsFound.
  ///
  /// In en, this message translates to:
  /// **'{count} background factors marked'**
  String backgroundItemsFound(String count);

  /// No description provided for @downloadPdf.
  ///
  /// In en, this message translates to:
  /// **'Download PDF report'**
  String get downloadPdf;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @print.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get print;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @savedToHistory.
  ///
  /// In en, this message translates to:
  /// **'Saved to History automatically'**
  String get savedToHistory;

  /// No description provided for @pdfSaved.
  ///
  /// In en, this message translates to:
  /// **'Report saved'**
  String get pdfSaved;

  /// No description provided for @pdfSavedTo.
  ///
  /// In en, this message translates to:
  /// **'Saved to: {path}'**
  String pdfSavedTo(String path);

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @pdfFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the report. Please try again.'**
  String get pdfFailed;

  /// No description provided for @deleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this result?'**
  String get deleteConfirmTitle;

  /// No description provided for @deleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get deleteConfirmBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No screenings yet. Completed screenings are saved here automatically.'**
  String get historyEmpty;

  /// No description provided for @allChildren.
  ///
  /// In en, this message translates to:
  /// **'All children'**
  String get allChildren;

  /// No description provided for @groupByChild.
  ///
  /// In en, this message translates to:
  /// **'Group by child'**
  String get groupByChild;

  /// No description provided for @progressTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress over time'**
  String get progressTitle;

  /// No description provided for @screeningsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} screenings'**
  String screeningsCount(String count);

  /// No description provided for @viewProgress.
  ///
  /// In en, this message translates to:
  /// **'View progress'**
  String get viewProgress;

  /// No description provided for @textSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get textSize;

  /// No description provided for @reduceMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get reduceMotion;

  /// No description provided for @reduceMotionHint.
  ///
  /// In en, this message translates to:
  /// **'Turn off animations and transitions.'**
  String get reduceMotionHint;

  /// No description provided for @focusMode.
  ///
  /// In en, this message translates to:
  /// **'One question at a time'**
  String get focusMode;

  /// No description provided for @focusModeHint.
  ///
  /// In en, this message translates to:
  /// **'Show a single question on each screen.'**
  String get focusModeHint;

  /// No description provided for @clearData.
  ///
  /// In en, this message translates to:
  /// **'Delete all saved data'**
  String get clearData;

  /// No description provided for @clearDataConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete all history and drafts from this phone?'**
  String get clearDataConfirm;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'Child Development Screening Report'**
  String get reportTitle;

  /// No description provided for @reportDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get reportDate;

  /// No description provided for @reportChild.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get reportChild;

  /// No description provided for @reportParent.
  ///
  /// In en, this message translates to:
  /// **'Parent / guardian'**
  String get reportParent;

  /// No description provided for @reportAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get reportAge;

  /// No description provided for @reportGroup.
  ///
  /// In en, this message translates to:
  /// **'Question set'**
  String get reportGroup;

  /// No description provided for @reportLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get reportLanguage;

  /// No description provided for @reportAnswers.
  ///
  /// In en, this message translates to:
  /// **'All questions and answers'**
  String get reportAnswers;

  /// No description provided for @reportQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get reportQuestion;

  /// No description provided for @reportAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get reportAnswer;

  /// No description provided for @page.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String page(String current, String total);

  /// No description provided for @notProvided.
  ///
  /// In en, this message translates to:
  /// **'Not provided'**
  String get notProvided;

  /// No description provided for @generatedBy.
  ///
  /// In en, this message translates to:
  /// **'Generated by Grow Awareness on this device. Not a diagnosis.'**
  String get generatedBy;

  /// No description provided for @sourcesLabel.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get sourcesLabel;

  /// No description provided for @years.
  ///
  /// In en, this message translates to:
  /// **'{count} years'**
  String years(String count);

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'{count} months'**
  String months(String count);

  /// No description provided for @noName.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get noName;

  /// No description provided for @reportSex.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get reportSex;

  /// No description provided for @sectionHeading.
  ///
  /// In en, this message translates to:
  /// **'Section {letter}: {name}'**
  String sectionHeading(String letter, String name);

  /// No description provided for @onbTitle1.
  ///
  /// In en, this message translates to:
  /// **'Every milestone matters'**
  String get onbTitle1;

  /// No description provided for @onbBody1.
  ///
  /// In en, this message translates to:
  /// **'Understand your child\'s development with greater confidence.'**
  String get onbBody1;

  /// No description provided for @onbTitle2.
  ///
  /// In en, this message translates to:
  /// **'Understand your child better'**
  String get onbTitle2;

  /// No description provided for @onbBody2.
  ///
  /// In en, this message translates to:
  /// **'Explore age-appropriate developmental questions through a simple guided experience.'**
  String get onbBody2;

  /// No description provided for @onbTitle3.
  ///
  /// In en, this message translates to:
  /// **'Take the next step with confidence'**
  String get onbTitle3;

  /// No description provided for @onbBody3.
  ///
  /// In en, this message translates to:
  /// **'Receive understandable screening results and guidance on seeking professional support when needed.'**
  String get onbBody3;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @onbDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Grow Awareness is a screening aid for parents. It does not give a diagnosis.'**
  String get onbDisclaimer;

  /// No description provided for @guidedBy.
  ///
  /// In en, this message translates to:
  /// **'Developed under expert supervision'**
  String get guidedBy;

  /// No description provided for @homeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Every milestone matters.'**
  String get homeHeadline;

  /// No description provided for @homeSubline.
  ///
  /// In en, this message translates to:
  /// **'Understand your child\'s development, one step at a time.'**
  String get homeSubline;

  /// No description provided for @startDevScreening.
  ///
  /// In en, this message translates to:
  /// **'Start developmental screening'**
  String get startDevScreening;

  /// No description provided for @ageRangeChip.
  ///
  /// In en, this message translates to:
  /// **'12 months – 7+ years'**
  String get ageRangeChip;

  /// No description provided for @durationChip.
  ///
  /// In en, this message translates to:
  /// **'About 10 minutes'**
  String get durationChip;

  /// No description provided for @privateChip.
  ///
  /// In en, this message translates to:
  /// **'Stays on your phone'**
  String get privateChip;

  /// No description provided for @latestCheck.
  ///
  /// In en, this message translates to:
  /// **'Latest screening'**
  String get latestCheck;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @learn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get learn;

  /// No description provided for @learnTeaserBody.
  ///
  /// In en, this message translates to:
  /// **'Clear, kind information about autism, development and when to seek support.'**
  String get learnTeaserBody;

  /// No description provided for @read.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get read;

  /// No description provided for @continueWhereLeft.
  ///
  /// In en, this message translates to:
  /// **'Continue where you left off'**
  String get continueWhereLeft;

  /// No description provided for @childInfoIntro.
  ///
  /// In en, this message translates to:
  /// **'A few details help us choose the right questions for your child\'s age.'**
  String get childInfoIntro;

  /// No description provided for @privacyShort.
  ///
  /// In en, this message translates to:
  /// **'Saved only on this phone. Nothing is sent anywhere.'**
  String get privacyShort;

  /// No description provided for @accessibility.
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get accessibility;

  /// No description provided for @dataSection.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get dataSection;

  /// No description provided for @historyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No screenings yet'**
  String get historyEmptyTitle;

  /// No description provided for @textPreview.
  ///
  /// In en, this message translates to:
  /// **'This is how text will look.'**
  String get textPreview;

  /// No description provided for @resultScale.
  ///
  /// In en, this message translates to:
  /// **'Result scale'**
  String get resultScale;

  /// No description provided for @yourReport.
  ///
  /// In en, this message translates to:
  /// **'Your report'**
  String get yourReport;

  /// No description provided for @yourReportBody.
  ///
  /// In en, this message translates to:
  /// **'Download a PDF to keep, print or share with your doctor.'**
  String get yourReportBody;

  /// No description provided for @progressSaved.
  ///
  /// In en, this message translates to:
  /// **'Progress saved. You can continue any time from Home.'**
  String get progressSaved;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'en',
    'hi',
    'pa',
    'ps',
    'sd',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'pa':
      return AppLocalizationsPa();
    case 'ps':
      return AppLocalizationsPs();
    case 'sd':
      return AppLocalizationsSd();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
