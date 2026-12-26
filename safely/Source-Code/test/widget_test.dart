import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:safely/database/database_helper.dart';
import 'package:safely/localization/generated/app_localizations.dart';
import 'package:safely/main.dart';
import 'package:safely/providers/content_provider.dart';
import 'package:safely/providers/preferences_provider.dart';
import 'package:safely/providers/quiz_provider.dart';
import 'package:safely/screens/quiz_screen.dart';
import 'package:safely/screens/settings_screen.dart';
import 'package:safely/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfiNoIsolate;
  });

  late DatabaseHelper helper;

  setUp(() async {
    helper = DatabaseHelper.forTesting(inMemoryDatabasePath);
    await helper.database;
  });

  tearDown(() async {
    await helper.close();
  });

  Future<PreferencesProvider> pumpApp(
    WidgetTester tester, {
    Map<String, Object> prefs = const <String, Object>{},
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    SharedPreferences.setMockInitialValues(prefs);
    final shared = await SharedPreferences.getInstance();
    final preferences = PreferencesProvider(shared);
    final content = ContentProvider(helper);

    await tester.pumpWidget(
      SafelyApp(preferences: preferences, content: content),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pumpAndSettle();
    return preferences;
  }

  Future<void> scrollTo(WidgetTester tester, Finder finder) async {
    await tester.scrollUntilVisible(
      finder,
      260,
      maxScrolls: 40,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
  }

  testWidgets('onboarding: Next through 3 pages and Get Started opens Home', (
    tester,
  ) async {
    final en = lookupAppLocalizations(const Locale('en'));
    await pumpApp(tester);

    expect(find.text(en.onboardTitle1), findsOneWidget);
    expect(find.text(en.skip), findsOneWidget);

    await tester.tap(find.text(en.next));
    await tester.pumpAndSettle();
    expect(find.text(en.onboardTitle2), findsOneWidget);

    await tester.tap(find.text(en.next));
    await tester.pumpAndSettle();
    expect(find.text(en.onboardTitle3), findsOneWidget);
    expect(find.text(en.getStarted), findsOneWidget);

    await tester.tap(find.text(en.getStarted));
    await tester.pumpAndSettle();

    expect(find.text(en.homeWelcomeTitle), findsOneWidget);
    expect(find.text(en.homeQuizTitle), findsOneWidget);
    expect(find.text(en.homeEmergencyTitle), findsOneWidget);

    final stored = await SharedPreferences.getInstance();
    expect(stored.getBool(AppConstants.prefOnboardingComplete), isTrue);
    expect(
      PreferencesProvider(stored).onboardingComplete,
      isTrue,
      reason: 'onboarding choice must survive a provider restart',
    );
  });

  testWidgets('onboarding: Skip goes straight to Home and is persisted', (
    tester,
  ) async {
    final en = lookupAppLocalizations(const Locale('en'));
    await pumpApp(tester);

    expect(find.text(en.onboardTitle1), findsOneWidget);
    await tester.tap(find.text(en.skip));
    await tester.pumpAndSettle();

    expect(find.text(en.homeWelcomeTitle), findsOneWidget);
    final stored = await SharedPreferences.getInstance();
    expect(stored.getBool(AppConstants.prefOnboardingComplete), isTrue);
  });

  testWidgets('home dashboard shows all required sections and shortcuts', (
    tester,
  ) async {
    final en = lookupAppLocalizations(const Locale('en'));
    await pumpApp(
      tester,
      prefs: <String, Object>{AppConstants.prefOnboardingComplete: true},
    );

    expect(find.text(en.homeGreeting), findsOneWidget);
    expect(find.text(en.homeWelcomeTitle), findsOneWidget);
    expect(find.text(en.homeSearchHint), findsOneWidget);
    expect(find.text(en.homeQuizTitle), findsOneWidget);
    expect(find.text(en.homeEmergencyTitle), findsOneWidget);

    expect(find.text(en.navHome), findsOneWidget);
    expect(find.text(en.navLearn), findsOneWidget);
    expect(find.text(en.navQuiz), findsOneWidget);
    expect(find.text(en.navSaved), findsOneWidget);
    expect(find.text(en.navEmergency), findsOneWidget);

    await scrollTo(tester, find.text(en.homeDailyTip));
    expect(find.text(en.homeDailyTip), findsOneWidget);

    await scrollTo(tester, find.text(en.homeFeatured));
    expect(find.text(en.homeFeatured), findsOneWidget);

    await scrollTo(tester, find.text(en.homeStartHere));
    expect(find.text(en.homeStartHere), findsOneWidget);

    await scrollTo(tester, find.text(en.homeCategories));
    expect(find.text(en.homeCategories), findsOneWidget);
    await scrollTo(tester, find.text('Women\'s Safety Rights'));
    expect(find.text('Women\'s Safety Rights'), findsOneWidget);
  });

  testWidgets(
    'search opens a bilingual topic, bookmark and completion persist',
    (tester) async {
      final en = lookupAppLocalizations(const Locale('en'));
      await pumpApp(
        tester,
        prefs: <String, Object>{AppConstants.prefOnboardingComplete: true},
      );

      await tester.tap(find.text(en.homeSearchHint));
      await tester.pumpAndSettle();
      expect(find.byType(TextField), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'liberty');
      await tester.pump(const Duration(milliseconds: 320));
      await tester.pumpAndSettle();

      expect(find.text(en.searchResults(1)), findsOneWidget);
      expect(
        find.text('Your Right to Life and Personal Liberty'),
        findsOneWidget,
      );
      await tester.tap(find.text('Your Right to Life and Personal Liberty'));
      await tester.pumpAndSettle();

      // Header: last-reviewed date, bookmark and completion controls.
      expect(find.text(en.topicLastReviewed('23 December 2026')), findsWidgets);
      expect(find.text(en.topicBookmark), findsOneWidget);

      await tester.tap(find.text(en.topicBookmark));
      await tester.pumpAndSettle();
      expect(find.text(en.topicBookmarked), findsOneWidget);

      final content = Provider.of<ContentProvider>(
        tester.element(find.text(en.topicBookmarked)),
        listen: false,
      );

      await tester.tap(find.text(en.topicMarkComplete));
      await tester.pumpAndSettle();
      expect(content.isCompleted(1), isTrue);
      expect(find.text(en.topicMarkIncomplete), findsOneWidget);
      await scrollTo(tester, find.text(en.topicCompletedBanner));
      expect(find.text(en.topicCompletedBanner), findsOneWidget);

      expect(content.isBookmarked(1), isTrue);
      expect(content.isCompleted(1), isTrue);
      expect(content.stats.completedTopics, 1);

      // All required learning sections are present.
      await scrollTo(tester, find.text(en.topicMeaning));
      expect(find.text(en.topicMeaning), findsOneWidget);
      await scrollTo(tester, find.text(en.topicRights));
      expect(find.text(en.topicRights), findsOneWidget);
      await scrollTo(tester, find.text(en.topicExample));
      expect(find.text(en.topicExample), findsOneWidget);
      await scrollTo(tester, find.text(en.topicActions));
      expect(find.text(en.topicActions), findsOneWidget);
      await scrollTo(tester, find.text(en.topicNextSteps));
      expect(find.text(en.topicNextSteps), findsOneWidget);
      await scrollTo(tester, find.text(en.topicPrecautions));
      expect(find.text(en.topicPrecautions), findsOneWidget);
      await scrollTo(tester, find.text(en.topicSources));
      expect(find.text(en.topicSources), findsOneWidget);
      await scrollTo(tester, find.text(en.topicQuizCta));
      expect(find.text(en.topicQuizCta), findsOneWidget);
      await scrollTo(tester, find.text(en.topicDisclaimer));
      expect(find.text(en.topicDisclaimer), findsOneWidget);

      // Back to Search, back to Home, then inspect Saved tab.
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();

      await tester.tap(find.text(en.navSaved));
      await tester.pumpAndSettle();
      expect(find.text(en.savedTitle), findsOneWidget);
      expect(
        find.text('Your Right to Life and Personal Liberty'),
        findsOneWidget,
      );
    },
  );

  testWidgets('quiz flow: answer all questions, score, history and retake', (
    tester,
  ) async {
    final en = lookupAppLocalizations(const Locale('en'));
    await pumpApp(
      tester,
      prefs: <String, Object>{AppConstants.prefOnboardingComplete: true},
    );

    await tester.tap(find.text(en.homeQuizTitle));
    await tester.pumpAndSettle();
    expect(find.text(en.quizChooseCategory), findsOneWidget);

    await tester.tap(find.text('Personal Safety Rights').first);
    await tester.pumpAndSettle();

    final quiz = Provider.of<QuizProvider>(
      tester.element(find.byType(QuizScreen)),
      listen: false,
    );
    expect(quiz.inProgress, isTrue);
    expect(quiz.total, 6);

    for (var i = 0; i < 6; i++) {
      final question = quiz.currentQuestion!;
      final answerText = question.options('en')[question.correctAnswer];

      final option = find.text(answerText).last;
      await tester.ensureVisible(option);
      await tester.pumpAndSettle();
      await tester.tap(option);
      await tester.pumpAndSettle();

      expect(find.text(en.quizCorrect), findsOneWidget);
      expect(find.text(en.quizExplanation), findsOneWidget);

      final isLast = quiz.isLastQuestion;
      final next = find.text(isLast ? en.quizFinish : en.quizNext);
      await tester.tap(next);
      await tester.pumpAndSettle();
    }

    expect(quiz.isFinished, isTrue);
    expect(quiz.lastResult?.correctAnswers, 6);
    expect(quiz.lastResult?.totalQuestions, 6);
    expect(quiz.lastResult?.percentage, 100);

    final stats = await helper.getLearningStats();
    expect(stats.quizAttempts, 1);
    expect(stats.bestScore, 100);

    expect(find.text(en.quizResultTitle), findsWidgets);
    expect(find.text(en.quizPercentage(100)), findsOneWidget);
    expect(find.text(en.quizScore(6, 6)), findsOneWidget);
    expect(find.text(en.quizGreat), findsOneWidget);
    expect(find.text(en.quizRetake), findsOneWidget);
    expect(find.text(en.quizBackToQuiz), findsOneWidget);

    // Retake starts a fresh attempt in the same category.
    await tester.tap(find.text(en.quizRetake));
    await tester.pumpAndSettle();
    expect(quiz.inProgress, isTrue);
    expect(quiz.total, 6);

    // Reset to the category list and verify persisted best score/history.
    quiz.reset();
    await tester.pumpAndSettle();
    expect(find.text(en.quizBest(100)), findsWidgets);
    expect(find.text(en.quizAttempts(1)), findsOneWidget);

    await scrollTo(tester, find.text(en.quizHistory));
    expect(find.text(en.quizHistory), findsOneWidget);
    expect(find.text(en.quizNoHistory), findsNothing);
  });

  testWidgets('emergency screen exposes helplines and confirmation dialog', (
    tester,
  ) async {
    final en = lookupAppLocalizations(const Locale('en'));
    await pumpApp(
      tester,
      prefs: <String, Object>{AppConstants.prefOnboardingComplete: true},
    );

    await tester.tap(find.text(en.navEmergency));
    await tester.pumpAndSettle();

    expect(find.text(en.emergencyTitle), findsOneWidget);
    expect(find.text(en.emergencyDisclaimer), findsOneWidget);
    expect(find.text(AppConstants.phoneErss), findsOneWidget);
    expect(find.text(en.helpline112Name), findsOneWidget);

    // Explicit confirmation before launching the dialer.
    await tester.tap(find.text(en.callNow).first);
    await tester.pumpAndSettle();
    expect(find.text(en.emergencyCallTitle('112')), findsOneWidget);
    expect(find.text(en.emergencyCallConfirm), findsWidgets);

    await tester.tap(find.text(en.cancel));
    await tester.pumpAndSettle();
    expect(find.text(en.emergencyCallTitle('112')), findsNothing);

    await scrollTo(tester, find.text(en.helpline181Name));
    expect(find.text(AppConstants.phoneWomen), findsOneWidget);

    await scrollTo(tester, find.text(en.helpline1098Name));
    expect(find.text(AppConstants.phoneChild), findsOneWidget);

    await scrollTo(tester, find.text(en.helpline1930Name));
    expect(find.text(AppConstants.phoneCyber), findsOneWidget);

    await scrollTo(tester, find.text(en.emergencyNote));
    expect(find.text(en.emergencyNote), findsOneWidget);
  });

  testWidgets('settings persist theme and Tamil language across restart', (
    tester,
  ) async {
    final en = lookupAppLocalizations(const Locale('en'));
    final ta = lookupAppLocalizations(const Locale('ta'));
    await pumpApp(
      tester,
      prefs: <String, Object>{AppConstants.prefOnboardingComplete: true},
    );

    await tester.tap(find.byTooltip(en.settingsTitle));
    await tester.pumpAndSettle();
    expect(find.text(en.settingsTitle), findsOneWidget);

    await tester.tap(find.text(en.settingsThemeDark));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.byType(SettingsScreen))).brightness,
      Brightness.dark,
    );

    await tester.tap(find.text('த'));
    await tester.pumpAndSettle();
    expect(
      AppLocalizations.of(tester.element(find.byType(SettingsScreen)))
          .localeName,
      'ta',
    );

    final stored = await SharedPreferences.getInstance();
    expect(stored.getString(AppConstants.prefLanguage), 'ta');
    expect(stored.getString(AppConstants.prefThemeMode), 'dark');

    final restored = PreferencesProvider(stored);
    expect(restored.languageCode, 'ta');
    expect(restored.themeMode, ThemeMode.dark);
    expect(restored.notificationsEnabled, isFalse);

    // Notification preference persistence (without invoking the platform plugin).
    await Provider.of<PreferencesProvider>(
      tester.element(find.byType(SettingsScreen)),
      listen: false,
    ).setNotificationsEnabled(true);
    expect(
      PreferencesProvider(stored).notificationsEnabled,
      isTrue,
      reason: 'notification preference must survive a provider restart',
    );

    await scrollTo(tester, find.text(ta.settingsAbout));
    expect(find.text(ta.settingsAbout), findsOneWidget);
    await scrollTo(tester, find.text(ta.settingsDisclaimer));
    expect(find.text(ta.settingsPrivacy), findsOneWidget);
    expect(find.text(ta.settingsDisclaimer), findsOneWidget);
    await scrollTo(tester, find.text(ta.settingsVersion('1.0.0')));
    expect(find.text(ta.settingsVersion('1.0.0')), findsOneWidget);
    expect(find.text(ta.settingsDataNote), findsOneWidget);
  });
}
