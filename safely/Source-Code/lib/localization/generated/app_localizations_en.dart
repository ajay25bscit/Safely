// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'SAFELY';

  @override
  String get appTagline => 'Know Your Rights. Stay Safe.';

  @override
  String get loading => 'Loading...';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get errorBody =>
      'We couldn\'t load your offline library. Please try again.';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get ok => 'OK';

  @override
  String get call => 'Call';

  @override
  String get viewAll => 'View all';

  @override
  String get back => 'Back';

  @override
  String get onboardTitle1 => 'Know your rights, every day';

  @override
  String get onboardBody1 =>
      'Explore clear, practical guidance on personal, family, workplace, cyber, consumer and road safety rights in India.';

  @override
  String get onboardTitle2 => 'Learn in English or Tamil';

  @override
  String get onboardBody2 =>
      'Switch languages anytime. Every topic, quiz and safety tip is available in both languages, completely offline.';

  @override
  String get onboardTitle3 => 'Act safely in an emergency';

  @override
  String get onboardBody3 =>
      'One tap to call 112 and other official helplines, plus quizzes to help you prepare before a crisis.';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get Started';

  @override
  String onboardStep(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navLearn => 'Learn';

  @override
  String get navQuiz => 'Quiz';

  @override
  String get navSaved => 'Saved';

  @override
  String get navEmergency => 'Emergency';

  @override
  String get homeGreeting => 'Namaste, stay informed';

  @override
  String get homeWelcomeTitle => 'How can we help you stay safe today?';

  @override
  String get homeSearchHint => 'Search rights, topics or keywords';

  @override
  String get homeCategories => 'Safety categories';

  @override
  String get homeDailyTip => 'Daily safety tip';

  @override
  String get homeFeatured => 'Featured topic';

  @override
  String get homeContinue => 'Continue learning';

  @override
  String get homeStartHere => 'Start here';

  @override
  String get homeQuizTitle => 'Test your awareness';

  @override
  String get homeQuizSubtitle => 'Short quizzes with clear explanations';

  @override
  String get homeEmergencyTitle => 'Emergency help';

  @override
  String get homeEmergencySubtitle => 'Call 112 or a helpline quickly';

  @override
  String get homeProgressTitle => 'Your learning progress';

  @override
  String homeProgressSubtitle(int completed, int total) {
    return '$completed of $total topics completed';
  }

  @override
  String get homeQuickActions => 'Quick actions';

  @override
  String get homeFeaturedBadge => 'Featured';

  @override
  String get homeTipOfDay => 'Tip of the day';

  @override
  String minRead(int minutes) {
    return '$minutes min read';
  }

  @override
  String get startQuiz => 'Start quiz';

  @override
  String get viewProgress => 'View progress';

  @override
  String get callNow => 'Call now';

  @override
  String get learnTitle => 'Safety categories';

  @override
  String get learnSubtitle =>
      'Choose a category to explore your rights and practical steps.';

  @override
  String topicsCount(int count) {
    return '$count topics';
  }

  @override
  String get searchTitle => 'Search';

  @override
  String get searchHint => 'Search topics, categories or keywords';

  @override
  String get searchPrompt =>
      'Type a word like \'FIR\', \'POSH\', \'UPI\', \'helmet\' or \'112\'.';

  @override
  String get searchNoResults => 'No topics found';

  @override
  String get searchNoResultsBody =>
      'Try a different word or browse the safety categories.';

  @override
  String searchResults(int count) {
    return '$count results';
  }

  @override
  String get searchClear => 'Clear search';

  @override
  String get searchBrowse => 'Browse categories';

  @override
  String get searchAllTopics => 'All topics';

  @override
  String get topicOverview => 'Overview';

  @override
  String get topicMeaning => 'What it means';

  @override
  String get topicRights => 'Important rights';

  @override
  String get topicExample => 'Real-life example';

  @override
  String get topicActions => 'Recommended actions';

  @override
  String get topicNextSteps => 'Lawful next steps';

  @override
  String get topicPrecautions => 'Safety precautions';

  @override
  String get topicSources => 'Official references';

  @override
  String topicLastReviewed(String date) {
    return 'Last reviewed: $date';
  }

  @override
  String get topicBookmark => 'Bookmark';

  @override
  String get topicBookmarked => 'Bookmarked';

  @override
  String get topicMarkComplete => 'Mark as completed';

  @override
  String get topicCompleted => 'Completed';

  @override
  String get topicMarkIncomplete => 'Mark as not completed';

  @override
  String get topicQuizCta => 'Test your knowledge';

  @override
  String get topicQuizCtaBody => 'Answer 6 quick questions in this category.';

  @override
  String get topicNotCompleted => 'Not completed yet';

  @override
  String get topicCompletedBanner => 'You have completed this topic';

  @override
  String get topicDisclaimer =>
      'General awareness only. Laws and procedures can change. For your specific situation, consult a qualified lawyer or approach DLSA (15100).';

  @override
  String get topicNotFound => 'Topic not found';

  @override
  String topicReadTime(int minutes) {
    return '$minutes min read';
  }

  @override
  String get quizTitle => 'Safety quiz';

  @override
  String get quizSubtitle =>
      'Check your understanding and learn from every answer.';

  @override
  String get quizChooseCategory => 'Choose a quiz';

  @override
  String get quizAllCategories => 'All categories';

  @override
  String get quizAllCategoriesDesc => '60 questions mixed from every category';

  @override
  String quizCategoryDesc(int count) {
    return '$count questions';
  }

  @override
  String get quizStart => 'Start quiz';

  @override
  String quizQuestion(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get quizCorrect => 'Correct!';

  @override
  String get quizIncorrect => 'Not quite';

  @override
  String quizCorrectAnswer(String answer) {
    return 'Correct answer: $answer';
  }

  @override
  String get quizExplanation => 'Why this matters';

  @override
  String get quizNext => 'Next question';

  @override
  String get quizFinish => 'See my result';

  @override
  String get quizResultTitle => 'Quiz complete';

  @override
  String quizScore(int correct, int total) {
    return '$correct out of $total correct';
  }

  @override
  String quizPercentage(int percent) {
    return '$percent%';
  }

  @override
  String get quizGreat => 'Excellent! You know your rights well.';

  @override
  String get quizGood =>
      'Good work. Review the explanations to strengthen your knowledge.';

  @override
  String get quizKeepLearning =>
      'Keep learning. Read the topic guides and try again.';

  @override
  String get quizRetake => 'Retake quiz';

  @override
  String get quizBackToQuiz => 'Back to quiz';

  @override
  String get quizHistory => 'Recent attempts';

  @override
  String get quizNoHistory =>
      'No quiz attempts yet. Take your first quiz to see your progress.';

  @override
  String quizBest(int percent) {
    return 'Best score: $percent%';
  }

  @override
  String quizAttempts(int count) {
    return '$count attempts';
  }

  @override
  String get quizReviewNote => 'Explanations are shown after each answer.';

  @override
  String get quizReviewAnswers => 'Review answers';

  @override
  String quizYourAnswer(String answer) {
    return 'Your answer: $answer';
  }

  @override
  String get quizExitTitle => 'Leave quiz?';

  @override
  String get quizExitBody => 'Your current attempt will be lost.';

  @override
  String get quizExitConfirm => 'Leave';

  @override
  String get quizExitStay => 'Keep going';

  @override
  String get quizSelectAnswer => 'Select an answer to continue';

  @override
  String get emergencyTitle => 'Emergency help';

  @override
  String get emergencyIntro =>
      'Tap a helpline to call. Stay calm and share your exact location.';

  @override
  String get emergencyDisclaimer =>
      'SAFELY is not an emergency response service. It does not send help, track your location or contact anyone. In an emergency, dial 112 directly on your phone.';

  @override
  String emergencyCallTitle(String number) {
    return 'Call $number?';
  }

  @override
  String emergencyCallBody(String name, String number) {
    return 'You are about to call $name ($number). If this is not a life-threatening emergency, consider the right helpline.';
  }

  @override
  String get emergencyCallConfirm => 'Call now';

  @override
  String get emergencyTapToCall => 'Tap to call';

  @override
  String get emergencyAvailable => '24x7';

  @override
  String get emergencyNote =>
      'Calls are handled by government or official helpline teams, not by SAFELY.';

  @override
  String get helpline112Name => 'ERSS Emergency Response';

  @override
  String get helpline112Purpose =>
      'Police, fire, ambulance and other immediate emergencies across India.';

  @override
  String get helpline181Name => 'Women Helpline';

  @override
  String get helpline181Purpose =>
      'Support for women facing violence, harassment or distress.';

  @override
  String get helpline1098Name => 'Child Helpline';

  @override
  String get helpline1098Purpose =>
      'Care and protection for children in danger or need.';

  @override
  String get helpline1930Name => 'Cyber Fraud Helpline';

  @override
  String get helpline1930Purpose =>
      'Report online financial fraud quickly so transfers can be frozen.';

  @override
  String get helpline15100Name => 'NALSA Legal Aid Helpline';

  @override
  String get helpline15100Purpose =>
      'Free legal aid, advice and access to legal services.';

  @override
  String get helpline14567Name => 'Elder Line';

  @override
  String get helpline14567Purpose =>
      'Guidance, emotional support and referrals for senior citizens.';

  @override
  String get helpline1915Name => 'National Consumer Helpline';

  @override
  String get helpline1915Purpose =>
      'Consumer complaints, guidance and grievance redress.';

  @override
  String get helpline14416Name => 'Tele-MANAS';

  @override
  String get helpline14416Purpose =>
      'Free 24x7 mental health support and counselling.';

  @override
  String get emergencyCategoryTitle => 'Other official helplines';

  @override
  String get emergencyQuickTipTitle => 'Before you call';

  @override
  String get emergencyQuickTip1 =>
      'Know your exact location or nearest landmark.';

  @override
  String get emergencyQuickTip2 =>
      'Say what happened and how many people need help.';

  @override
  String get emergencyQuickTip3 => 'Keep the phone line free for a callback.';

  @override
  String get emergencyNumberNotFound =>
      'Unable to open the dialer. Please dial the number manually.';

  @override
  String get savedTitle => 'Bookmarks';

  @override
  String get savedSubtitle => 'Your saved topics for quick revision.';

  @override
  String get savedEmpty => 'No bookmarks yet';

  @override
  String get savedEmptyBody =>
      'Tap the bookmark icon on any topic to save it here for quick access offline.';

  @override
  String get savedBrowse => 'Browse topics';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsAppearanceSubtitle =>
      'Choose light, dark or follow your device';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSubtitle =>
      'Applies to menus, topics, quizzes and tips';

  @override
  String get settingsEnglish => 'English';

  @override
  String get settingsTamil => 'தமிழ்';

  @override
  String get settingsNotifications => 'Daily safety reminder';

  @override
  String get settingsNotificationsSubtitle => 'A short daily tip at 9:00 AM';

  @override
  String get settingsNotificationsOn => 'Daily reminder scheduled';

  @override
  String get settingsNotificationsOff => 'Daily reminder turned off';

  @override
  String get settingsNotificationsDenied =>
      'Notification permission was not granted. Enable it in device settings.';

  @override
  String get settingsLearningProgress => 'Learning progress';

  @override
  String get settingsLearningProgressSubtitle =>
      'See completed topics, quiz attempts and scores';

  @override
  String get settingsAbout => 'About SAFELY';

  @override
  String get settingsPrivacy => 'Privacy policy';

  @override
  String get settingsDisclaimer => 'Disclaimer';

  @override
  String settingsVersion(String version) {
    return 'Version $version';
  }

  @override
  String get settingsLegal => 'Legal & information';

  @override
  String get settingsDataNote => 'Your data stays on this device';

  @override
  String get progressTitle => 'Learning progress';

  @override
  String get progressOverall => 'Overall completion';

  @override
  String get progressCompletedTopics => 'Topics completed';

  @override
  String get progressQuizAttempts => 'Quiz attempts';

  @override
  String get progressBestScore => 'Best quiz score';

  @override
  String get progressBookmarks => 'Bookmarks';

  @override
  String get progressCategoriesStarted => 'Categories started';

  @override
  String get progressContinue => 'Continue learning';

  @override
  String get progressNoActivity => 'No progress yet';

  @override
  String get progressNoActivityBody =>
      'Open a topic or take a quiz to start tracking your progress.';

  @override
  String get progressExplore => 'Explore topics';

  @override
  String get progressByCategory => 'Category breakdown';

  @override
  String progressCompletedCount(int completed, int total) {
    return '$completed/$total';
  }

  @override
  String get progressInsightTitle => 'Keep going';

  @override
  String get progressInsightBody =>
      'Small steps add up. Read one topic today and try its quiz.';

  @override
  String progressPercentValue(int percent) {
    return '$percent%';
  }

  @override
  String get aboutTitle => 'About SAFELY';

  @override
  String get aboutBody =>
      'SAFELY is a free, offline-first safety rights awareness app for people in India. It explains 40 practical topics across 10 safety categories in English and Tamil, with 60 quiz questions and daily safety tips. Content is based on Indian laws and official sources, with a last-reviewed date on every topic.\n\nSAFELY is an educational project. It does not provide legal representation or emergency response. For free legal aid, call NALSA at 15100. In an emergency, call 112.';

  @override
  String get privacyTitle => 'Privacy policy';

  @override
  String get privacyBody =>
      'SAFELY works fully offline. It does not require an account, does not connect to a backend, and does not collect, transmit or sell your personal data.\n\nYour language, theme, notification preference, bookmarks, quiz results and learning progress are stored only on your device in a local database and app preferences. If you enable the daily reminder, Android schedules a local notification on your device.\n\nIf you call a helpline or open an official link, your phone\'s dialer or browser handles it under that service\'s own privacy practices. Clearing app data removes all locally stored information.';

  @override
  String get disclaimerTitle => 'Disclaimer';

  @override
  String get disclaimerBody =>
      'SAFELY provides general legal awareness and safety education, not legal advice. Laws, rules, schemes, helpline numbers and procedures may change. The content was last reviewed on 23 December 2026.\n\nAlways verify current details with official sources or a qualified lawyer. Helplines and emergency services are operated by government or other official bodies; SAFELY does not answer calls or dispatch help. In an emergency, call 112. For free legal aid, call NALSA at 15100. If you are in immediate danger, do not wait for the app.';
}
