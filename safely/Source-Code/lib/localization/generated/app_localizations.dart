import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ta.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
    Locale('ta'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'SAFELY'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Know Your Rights. Stay Safe.'**
  String get appTagline;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorTitle;

  /// No description provided for @errorBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load your offline library. Please try again.'**
  String get errorBody;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @onboardTitle1.
  ///
  /// In en, this message translates to:
  /// **'Know your rights, every day'**
  String get onboardTitle1;

  /// No description provided for @onboardBody1.
  ///
  /// In en, this message translates to:
  /// **'Explore clear, practical guidance on personal, family, workplace, cyber, consumer and road safety rights in India.'**
  String get onboardBody1;

  /// No description provided for @onboardTitle2.
  ///
  /// In en, this message translates to:
  /// **'Learn in English or Tamil'**
  String get onboardTitle2;

  /// No description provided for @onboardBody2.
  ///
  /// In en, this message translates to:
  /// **'Switch languages anytime. Every topic, quiz and safety tip is available in both languages, completely offline.'**
  String get onboardBody2;

  /// No description provided for @onboardTitle3.
  ///
  /// In en, this message translates to:
  /// **'Act safely in an emergency'**
  String get onboardTitle3;

  /// No description provided for @onboardBody3.
  ///
  /// In en, this message translates to:
  /// **'One tap to call 112 and other official helplines, plus quizzes to help you prepare before a crisis.'**
  String get onboardBody3;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @onboardStep.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String onboardStep(int current, int total);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get navLearn;

  /// No description provided for @navQuiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get navQuiz;

  /// No description provided for @navSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get navSaved;

  /// No description provided for @navEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get navEmergency;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Namaste, stay informed'**
  String get homeGreeting;

  /// No description provided for @homeWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'How can we help you stay safe today?'**
  String get homeWelcomeTitle;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search rights, topics or keywords'**
  String get homeSearchHint;

  /// No description provided for @homeCategories.
  ///
  /// In en, this message translates to:
  /// **'Safety categories'**
  String get homeCategories;

  /// No description provided for @homeDailyTip.
  ///
  /// In en, this message translates to:
  /// **'Daily safety tip'**
  String get homeDailyTip;

  /// No description provided for @homeFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured topic'**
  String get homeFeatured;

  /// No description provided for @homeContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue learning'**
  String get homeContinue;

  /// No description provided for @homeStartHere.
  ///
  /// In en, this message translates to:
  /// **'Start here'**
  String get homeStartHere;

  /// No description provided for @homeQuizTitle.
  ///
  /// In en, this message translates to:
  /// **'Test your awareness'**
  String get homeQuizTitle;

  /// No description provided for @homeQuizSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Short quizzes with clear explanations'**
  String get homeQuizSubtitle;

  /// No description provided for @homeEmergencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Emergency help'**
  String get homeEmergencyTitle;

  /// No description provided for @homeEmergencySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Call 112 or a helpline quickly'**
  String get homeEmergencySubtitle;

  /// No description provided for @homeProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Your learning progress'**
  String get homeProgressTitle;

  /// No description provided for @homeProgressSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} topics completed'**
  String homeProgressSubtitle(int completed, int total);

  /// No description provided for @homeQuickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get homeQuickActions;

  /// No description provided for @homeFeaturedBadge.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get homeFeaturedBadge;

  /// No description provided for @homeTipOfDay.
  ///
  /// In en, this message translates to:
  /// **'Tip of the day'**
  String get homeTipOfDay;

  /// No description provided for @minRead.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min read'**
  String minRead(int minutes);

  /// No description provided for @startQuiz.
  ///
  /// In en, this message translates to:
  /// **'Start quiz'**
  String get startQuiz;

  /// No description provided for @viewProgress.
  ///
  /// In en, this message translates to:
  /// **'View progress'**
  String get viewProgress;

  /// No description provided for @callNow.
  ///
  /// In en, this message translates to:
  /// **'Call now'**
  String get callNow;

  /// No description provided for @learnTitle.
  ///
  /// In en, this message translates to:
  /// **'Safety categories'**
  String get learnTitle;

  /// No description provided for @learnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a category to explore your rights and practical steps.'**
  String get learnSubtitle;

  /// No description provided for @topicsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} topics'**
  String topicsCount(int count);

  /// No description provided for @searchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTitle;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search topics, categories or keywords'**
  String get searchHint;

  /// No description provided for @searchPrompt.
  ///
  /// In en, this message translates to:
  /// **'Type a word like \'FIR\', \'POSH\', \'UPI\', \'helmet\' or \'112\'.'**
  String get searchPrompt;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No topics found'**
  String get searchNoResults;

  /// No description provided for @searchNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different word or browse the safety categories.'**
  String get searchNoResultsBody;

  /// No description provided for @searchResults.
  ///
  /// In en, this message translates to:
  /// **'{count} results'**
  String searchResults(int count);

  /// No description provided for @searchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get searchClear;

  /// No description provided for @searchBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse categories'**
  String get searchBrowse;

  /// No description provided for @searchAllTopics.
  ///
  /// In en, this message translates to:
  /// **'All topics'**
  String get searchAllTopics;

  /// No description provided for @topicOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get topicOverview;

  /// No description provided for @topicMeaning.
  ///
  /// In en, this message translates to:
  /// **'What it means'**
  String get topicMeaning;

  /// No description provided for @topicRights.
  ///
  /// In en, this message translates to:
  /// **'Important rights'**
  String get topicRights;

  /// No description provided for @topicExample.
  ///
  /// In en, this message translates to:
  /// **'Real-life example'**
  String get topicExample;

  /// No description provided for @topicActions.
  ///
  /// In en, this message translates to:
  /// **'Recommended actions'**
  String get topicActions;

  /// No description provided for @topicNextSteps.
  ///
  /// In en, this message translates to:
  /// **'Lawful next steps'**
  String get topicNextSteps;

  /// No description provided for @topicPrecautions.
  ///
  /// In en, this message translates to:
  /// **'Safety precautions'**
  String get topicPrecautions;

  /// No description provided for @topicSources.
  ///
  /// In en, this message translates to:
  /// **'Official references'**
  String get topicSources;

  /// No description provided for @topicLastReviewed.
  ///
  /// In en, this message translates to:
  /// **'Last reviewed: {date}'**
  String topicLastReviewed(String date);

  /// No description provided for @topicBookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get topicBookmark;

  /// No description provided for @topicBookmarked.
  ///
  /// In en, this message translates to:
  /// **'Bookmarked'**
  String get topicBookmarked;

  /// No description provided for @topicMarkComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as completed'**
  String get topicMarkComplete;

  /// No description provided for @topicCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get topicCompleted;

  /// No description provided for @topicMarkIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as not completed'**
  String get topicMarkIncomplete;

  /// No description provided for @topicQuizCta.
  ///
  /// In en, this message translates to:
  /// **'Test your knowledge'**
  String get topicQuizCta;

  /// No description provided for @topicQuizCtaBody.
  ///
  /// In en, this message translates to:
  /// **'Answer 6 quick questions in this category.'**
  String get topicQuizCtaBody;

  /// No description provided for @topicNotCompleted.
  ///
  /// In en, this message translates to:
  /// **'Not completed yet'**
  String get topicNotCompleted;

  /// No description provided for @topicCompletedBanner.
  ///
  /// In en, this message translates to:
  /// **'You have completed this topic'**
  String get topicCompletedBanner;

  /// No description provided for @topicDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'General awareness only. Laws and procedures can change. For your specific situation, consult a qualified lawyer or approach DLSA (15100).'**
  String get topicDisclaimer;

  /// No description provided for @topicNotFound.
  ///
  /// In en, this message translates to:
  /// **'Topic not found'**
  String get topicNotFound;

  /// No description provided for @topicReadTime.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min read'**
  String topicReadTime(int minutes);

  /// No description provided for @quizTitle.
  ///
  /// In en, this message translates to:
  /// **'Safety quiz'**
  String get quizTitle;

  /// No description provided for @quizSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check your understanding and learn from every answer.'**
  String get quizSubtitle;

  /// No description provided for @quizChooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose a quiz'**
  String get quizChooseCategory;

  /// No description provided for @quizAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get quizAllCategories;

  /// No description provided for @quizAllCategoriesDesc.
  ///
  /// In en, this message translates to:
  /// **'60 questions mixed from every category'**
  String get quizAllCategoriesDesc;

  /// No description provided for @quizCategoryDesc.
  ///
  /// In en, this message translates to:
  /// **'{count} questions'**
  String quizCategoryDesc(int count);

  /// No description provided for @quizStart.
  ///
  /// In en, this message translates to:
  /// **'Start quiz'**
  String get quizStart;

  /// No description provided for @quizQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String quizQuestion(int current, int total);

  /// No description provided for @quizCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct!'**
  String get quizCorrect;

  /// No description provided for @quizIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Not quite'**
  String get quizIncorrect;

  /// No description provided for @quizCorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer: {answer}'**
  String quizCorrectAnswer(String answer);

  /// No description provided for @quizExplanation.
  ///
  /// In en, this message translates to:
  /// **'Why this matters'**
  String get quizExplanation;

  /// No description provided for @quizNext.
  ///
  /// In en, this message translates to:
  /// **'Next question'**
  String get quizNext;

  /// No description provided for @quizFinish.
  ///
  /// In en, this message translates to:
  /// **'See my result'**
  String get quizFinish;

  /// No description provided for @quizResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Quiz complete'**
  String get quizResultTitle;

  /// No description provided for @quizScore.
  ///
  /// In en, this message translates to:
  /// **'{correct} out of {total} correct'**
  String quizScore(int correct, int total);

  /// No description provided for @quizPercentage.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String quizPercentage(int percent);

  /// No description provided for @quizGreat.
  ///
  /// In en, this message translates to:
  /// **'Excellent! You know your rights well.'**
  String get quizGreat;

  /// No description provided for @quizGood.
  ///
  /// In en, this message translates to:
  /// **'Good work. Review the explanations to strengthen your knowledge.'**
  String get quizGood;

  /// No description provided for @quizKeepLearning.
  ///
  /// In en, this message translates to:
  /// **'Keep learning. Read the topic guides and try again.'**
  String get quizKeepLearning;

  /// No description provided for @quizRetake.
  ///
  /// In en, this message translates to:
  /// **'Retake quiz'**
  String get quizRetake;

  /// No description provided for @quizBackToQuiz.
  ///
  /// In en, this message translates to:
  /// **'Back to quiz'**
  String get quizBackToQuiz;

  /// No description provided for @quizHistory.
  ///
  /// In en, this message translates to:
  /// **'Recent attempts'**
  String get quizHistory;

  /// No description provided for @quizNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No quiz attempts yet. Take your first quiz to see your progress.'**
  String get quizNoHistory;

  /// No description provided for @quizBest.
  ///
  /// In en, this message translates to:
  /// **'Best score: {percent}%'**
  String quizBest(int percent);

  /// No description provided for @quizAttempts.
  ///
  /// In en, this message translates to:
  /// **'{count} attempts'**
  String quizAttempts(int count);

  /// No description provided for @quizReviewNote.
  ///
  /// In en, this message translates to:
  /// **'Explanations are shown after each answer.'**
  String get quizReviewNote;

  /// No description provided for @quizReviewAnswers.
  ///
  /// In en, this message translates to:
  /// **'Review answers'**
  String get quizReviewAnswers;

  /// No description provided for @quizYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer: {answer}'**
  String quizYourAnswer(String answer);

  /// No description provided for @quizExitTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave quiz?'**
  String get quizExitTitle;

  /// No description provided for @quizExitBody.
  ///
  /// In en, this message translates to:
  /// **'Your current attempt will be lost.'**
  String get quizExitBody;

  /// No description provided for @quizExitConfirm.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get quizExitConfirm;

  /// No description provided for @quizExitStay.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get quizExitStay;

  /// No description provided for @quizSelectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Select an answer to continue'**
  String get quizSelectAnswer;

  /// No description provided for @emergencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Emergency help'**
  String get emergencyTitle;

  /// No description provided for @emergencyIntro.
  ///
  /// In en, this message translates to:
  /// **'Tap a helpline to call. Stay calm and share your exact location.'**
  String get emergencyIntro;

  /// No description provided for @emergencyDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'SAFELY is not an emergency response service. It does not send help, track your location or contact anyone. In an emergency, dial 112 directly on your phone.'**
  String get emergencyDisclaimer;

  /// No description provided for @emergencyCallTitle.
  ///
  /// In en, this message translates to:
  /// **'Call {number}?'**
  String emergencyCallTitle(String number);

  /// No description provided for @emergencyCallBody.
  ///
  /// In en, this message translates to:
  /// **'You are about to call {name} ({number}). If this is not a life-threatening emergency, consider the right helpline.'**
  String emergencyCallBody(String name, String number);

  /// No description provided for @emergencyCallConfirm.
  ///
  /// In en, this message translates to:
  /// **'Call now'**
  String get emergencyCallConfirm;

  /// No description provided for @emergencyTapToCall.
  ///
  /// In en, this message translates to:
  /// **'Tap to call'**
  String get emergencyTapToCall;

  /// No description provided for @emergencyAvailable.
  ///
  /// In en, this message translates to:
  /// **'24x7'**
  String get emergencyAvailable;

  /// No description provided for @emergencyNote.
  ///
  /// In en, this message translates to:
  /// **'Calls are handled by government or official helpline teams, not by SAFELY.'**
  String get emergencyNote;

  /// No description provided for @helpline112Name.
  ///
  /// In en, this message translates to:
  /// **'ERSS Emergency Response'**
  String get helpline112Name;

  /// No description provided for @helpline112Purpose.
  ///
  /// In en, this message translates to:
  /// **'Police, fire, ambulance and other immediate emergencies across India.'**
  String get helpline112Purpose;

  /// No description provided for @helpline181Name.
  ///
  /// In en, this message translates to:
  /// **'Women Helpline'**
  String get helpline181Name;

  /// No description provided for @helpline181Purpose.
  ///
  /// In en, this message translates to:
  /// **'Support for women facing violence, harassment or distress.'**
  String get helpline181Purpose;

  /// No description provided for @helpline1098Name.
  ///
  /// In en, this message translates to:
  /// **'Child Helpline'**
  String get helpline1098Name;

  /// No description provided for @helpline1098Purpose.
  ///
  /// In en, this message translates to:
  /// **'Care and protection for children in danger or need.'**
  String get helpline1098Purpose;

  /// No description provided for @helpline1930Name.
  ///
  /// In en, this message translates to:
  /// **'Cyber Fraud Helpline'**
  String get helpline1930Name;

  /// No description provided for @helpline1930Purpose.
  ///
  /// In en, this message translates to:
  /// **'Report online financial fraud quickly so transfers can be frozen.'**
  String get helpline1930Purpose;

  /// No description provided for @helpline15100Name.
  ///
  /// In en, this message translates to:
  /// **'NALSA Legal Aid Helpline'**
  String get helpline15100Name;

  /// No description provided for @helpline15100Purpose.
  ///
  /// In en, this message translates to:
  /// **'Free legal aid, advice and access to legal services.'**
  String get helpline15100Purpose;

  /// No description provided for @helpline14567Name.
  ///
  /// In en, this message translates to:
  /// **'Elder Line'**
  String get helpline14567Name;

  /// No description provided for @helpline14567Purpose.
  ///
  /// In en, this message translates to:
  /// **'Guidance, emotional support and referrals for senior citizens.'**
  String get helpline14567Purpose;

  /// No description provided for @helpline1915Name.
  ///
  /// In en, this message translates to:
  /// **'National Consumer Helpline'**
  String get helpline1915Name;

  /// No description provided for @helpline1915Purpose.
  ///
  /// In en, this message translates to:
  /// **'Consumer complaints, guidance and grievance redress.'**
  String get helpline1915Purpose;

  /// No description provided for @helpline14416Name.
  ///
  /// In en, this message translates to:
  /// **'Tele-MANAS'**
  String get helpline14416Name;

  /// No description provided for @helpline14416Purpose.
  ///
  /// In en, this message translates to:
  /// **'Free 24x7 mental health support and counselling.'**
  String get helpline14416Purpose;

  /// No description provided for @emergencyCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Other official helplines'**
  String get emergencyCategoryTitle;

  /// No description provided for @emergencyQuickTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you call'**
  String get emergencyQuickTipTitle;

  /// No description provided for @emergencyQuickTip1.
  ///
  /// In en, this message translates to:
  /// **'Know your exact location or nearest landmark.'**
  String get emergencyQuickTip1;

  /// No description provided for @emergencyQuickTip2.
  ///
  /// In en, this message translates to:
  /// **'Say what happened and how many people need help.'**
  String get emergencyQuickTip2;

  /// No description provided for @emergencyQuickTip3.
  ///
  /// In en, this message translates to:
  /// **'Keep the phone line free for a callback.'**
  String get emergencyQuickTip3;

  /// No description provided for @emergencyNumberNotFound.
  ///
  /// In en, this message translates to:
  /// **'Unable to open the dialer. Please dial the number manually.'**
  String get emergencyNumberNotFound;

  /// No description provided for @savedTitle.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get savedTitle;

  /// No description provided for @savedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your saved topics for quick revision.'**
  String get savedSubtitle;

  /// No description provided for @savedEmpty.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet'**
  String get savedEmpty;

  /// No description provided for @savedEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark icon on any topic to save it here for quick access offline.'**
  String get savedEmptyBody;

  /// No description provided for @savedBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse topics'**
  String get savedBrowse;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsAppearanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose light, dark or follow your device'**
  String get settingsAppearanceSubtitle;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Applies to menus, topics, quizzes and tips'**
  String get settingsLanguageSubtitle;

  /// No description provided for @settingsEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsEnglish;

  /// No description provided for @settingsTamil.
  ///
  /// In en, this message translates to:
  /// **'தமிழ்'**
  String get settingsTamil;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Daily safety reminder'**
  String get settingsNotifications;

  /// No description provided for @settingsNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A short daily tip at 9:00 AM'**
  String get settingsNotificationsSubtitle;

  /// No description provided for @settingsNotificationsOn.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder scheduled'**
  String get settingsNotificationsOn;

  /// No description provided for @settingsNotificationsOff.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder turned off'**
  String get settingsNotificationsOff;

  /// No description provided for @settingsNotificationsDenied.
  ///
  /// In en, this message translates to:
  /// **'Notification permission was not granted. Enable it in device settings.'**
  String get settingsNotificationsDenied;

  /// No description provided for @settingsLearningProgress.
  ///
  /// In en, this message translates to:
  /// **'Learning progress'**
  String get settingsLearningProgress;

  /// No description provided for @settingsLearningProgressSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See completed topics, quiz attempts and scores'**
  String get settingsLearningProgressSubtitle;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About SAFELY'**
  String get settingsAbout;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get settingsPrivacy;

  /// No description provided for @settingsDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer'**
  String get settingsDisclaimer;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String settingsVersion(String version);

  /// No description provided for @settingsLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal & information'**
  String get settingsLegal;

  /// No description provided for @settingsDataNote.
  ///
  /// In en, this message translates to:
  /// **'Your data stays on this device'**
  String get settingsDataNote;

  /// No description provided for @progressTitle.
  ///
  /// In en, this message translates to:
  /// **'Learning progress'**
  String get progressTitle;

  /// No description provided for @progressOverall.
  ///
  /// In en, this message translates to:
  /// **'Overall completion'**
  String get progressOverall;

  /// No description provided for @progressCompletedTopics.
  ///
  /// In en, this message translates to:
  /// **'Topics completed'**
  String get progressCompletedTopics;

  /// No description provided for @progressQuizAttempts.
  ///
  /// In en, this message translates to:
  /// **'Quiz attempts'**
  String get progressQuizAttempts;

  /// No description provided for @progressBestScore.
  ///
  /// In en, this message translates to:
  /// **'Best quiz score'**
  String get progressBestScore;

  /// No description provided for @progressBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get progressBookmarks;

  /// No description provided for @progressCategoriesStarted.
  ///
  /// In en, this message translates to:
  /// **'Categories started'**
  String get progressCategoriesStarted;

  /// No description provided for @progressContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue learning'**
  String get progressContinue;

  /// No description provided for @progressNoActivity.
  ///
  /// In en, this message translates to:
  /// **'No progress yet'**
  String get progressNoActivity;

  /// No description provided for @progressNoActivityBody.
  ///
  /// In en, this message translates to:
  /// **'Open a topic or take a quiz to start tracking your progress.'**
  String get progressNoActivityBody;

  /// No description provided for @progressExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore topics'**
  String get progressExplore;

  /// No description provided for @progressByCategory.
  ///
  /// In en, this message translates to:
  /// **'Category breakdown'**
  String get progressByCategory;

  /// No description provided for @progressCompletedCount.
  ///
  /// In en, this message translates to:
  /// **'{completed}/{total}'**
  String progressCompletedCount(int completed, int total);

  /// No description provided for @progressInsightTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get progressInsightTitle;

  /// No description provided for @progressInsightBody.
  ///
  /// In en, this message translates to:
  /// **'Small steps add up. Read one topic today and try its quiz.'**
  String get progressInsightBody;

  /// No description provided for @progressPercentValue.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String progressPercentValue(int percent);

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About SAFELY'**
  String get aboutTitle;

  /// No description provided for @aboutBody.
  ///
  /// In en, this message translates to:
  /// **'SAFELY is a free, offline-first safety rights awareness app for people in India. It explains 40 practical topics across 10 safety categories in English and Tamil, with 60 quiz questions and daily safety tips. Content is based on Indian laws and official sources, with a last-reviewed date on every topic.\n\nSAFELY is an educational project. It does not provide legal representation or emergency response. For free legal aid, call NALSA at 15100. In an emergency, call 112.'**
  String get aboutBody;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyTitle;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'SAFELY works fully offline. It does not require an account, does not connect to a backend, and does not collect, transmit or sell your personal data.\n\nYour language, theme, notification preference, bookmarks, quiz results and learning progress are stored only on your device in a local database and app preferences. If you enable the daily reminder, Android schedules a local notification on your device.\n\nIf you call a helpline or open an official link, your phone\'s dialer or browser handles it under that service\'s own privacy practices. Clearing app data removes all locally stored information.'**
  String get privacyBody;

  /// No description provided for @disclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer'**
  String get disclaimerTitle;

  /// No description provided for @disclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'SAFELY provides general legal awareness and safety education, not legal advice. Laws, rules, schemes, helpline numbers and procedures may change. The content was last reviewed on 23 December 2026.\n\nAlways verify current details with official sources or a qualified lawyer. Helplines and emergency services are operated by government or other official bodies; SAFELY does not answer calls or dispatch help. In an emergency, call 112. For free legal aid, call NALSA at 15100. If you are in immediate danger, do not wait for the app.'**
  String get disclaimerBody;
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
      <String>['en', 'ta'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ta':
      return AppLocalizationsTa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
