import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:safely/database/database_helper.dart';
import 'package:safely/database/database_seeder.dart';
import 'package:safely/models/quiz_result.dart';
import 'package:safely/utils/constants.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  late Directory tempDir;
  late DatabaseHelper helper;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('safely_db_test_');
    helper = DatabaseHelper.forTesting(p.join(tempDir.path, 'safely.db'));
    await helper.database;
  });

  tearDown(() async {
    await helper.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('creates all required tables and enforces foreign keys', () async {
    final db = await helper.database;
    final tables = await db.rawQuery(
      "SELECT name FROM sqlite_master WHERE type = 'table'",
    );
    final names = tables.map((r) => r['name'] as String).toSet();
    expect(
      names,
      containsAll(<String>[
        'categories',
        'topics',
        'bookmarks',
        'quiz_questions',
        'quiz_results',
        'learning_progress',
        'safety_tips',
      ]),
    );

    final pragma = await db.rawQuery('PRAGMA foreign_keys');
    expect(pragma.first.values.first, 1);

    await expectLater(
      db.insert('bookmarks', {
        'topic_id': 9999,
        'created_at': '2026-01-01T00:00:00.000Z',
      }),
      throwsA(isA<DatabaseException>()),
    );
    await expectLater(
      db.insert('topics', {
        'id': 999,
        'category_id': 999,
        'title_en': 'Invalid',
        'title_ta': 'à®¤à®µà®±à¯',
      }),
      throwsA(isA<DatabaseException>()),
    );
  });

  test(
    'seeds 10 categories, 40 bilingual topics, 60 quizzes, 12 tips',
    () async {
      final categories = await helper.getCategories();
      expect(categories, hasLength(10));
      expect(categories.map((c) => c.id), [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
      expect(categories.map((c) => c.topicCount).reduce((a, b) => a + b), 40);

      final topics = await helper.getAllTopics();
      expect(topics, hasLength(40));
      expect(topics.map((t) => t.id).toSet(), {
        for (var i = 1; i <= 40; i++) i,
      });
      for (final topic in topics) {
        expect(topic.categoryNameEn, isNotEmpty);
        expect(topic.categoryNameTa, isNotEmpty);
        for (final value in <String>[
          topic.titleEn,
          topic.titleTa,
          topic.introductionEn,
          topic.introductionTa,
          topic.meaningEn,
          topic.meaningTa,
          topic.rightsEn,
          topic.rightsTa,
          topic.exampleEn,
          topic.exampleTa,
          topic.actionsEn,
          topic.actionsTa,
          topic.nextStepsEn,
          topic.nextStepsTa,
          topic.precautionsEn,
          topic.precautionsTa,
          topic.keywordsEn,
          topic.keywordsTa,
          topic.sourceReference,
        ]) {
          expect(value.trim(), isNotEmpty, reason: 'topic ${topic.id}');
        }
        expect(topic.lastReviewed, AppConstants.contentLastReviewed);
        expect(topic.sourceReference, contains('https://'));
        expect(
          topic.rightsEn.contains('\n'),
          isTrue,
          reason: 'topic ${topic.id} rights newline',
        );
      }

      final quizzes = await helper.getQuizQuestions();
      expect(quizzes, hasLength(60));
      for (final q in quizzes) {
        expect(q.optionsEn, hasLength(4));
        expect(q.optionsTa, hasLength(4));
        expect(q.questionEn.trim(), isNotEmpty);
        expect(q.questionTa.trim(), isNotEmpty);
        expect(q.explanationEn.trim(), isNotEmpty);
        expect(q.explanationTa.trim(), isNotEmpty);
        expect(q.correctAnswer, inInclusiveRange(0, 3));
        expect(q.optionsEn.toSet(), hasLength(4));
        expect(q.optionsTa.toSet(), hasLength(4));
      }
      for (var categoryId = 1; categoryId <= 10; categoryId++) {
        final questions = await helper.getQuizQuestions(categoryId: categoryId);
        expect(questions, hasLength(6), reason: 'category $categoryId');
        expect(questions.every((q) => q.categoryId == categoryId), isTrue);
      }

      final tips = await helper.getSafetyTips();
      expect(tips, hasLength(12));
      expect(
        tips.every((t) => t.titleEn.isNotEmpty && t.titleTa.isNotEmpty),
        isTrue,
      );
    },
  );

  test(
    'topic categories have expected counts and featured topic exists',
    () async {
      expect(
        await helper.getTopicById(AppConstants.featuredTopicId),
        isNotNull,
      );
      final counts = <int, int>{};
      for (final category in await helper.getCategories()) {
        counts[category.id] = (await helper.getTopicsByCategory(category.id))
            .length;
      }
      expect(counts, {
        1: 4,
        2: 4,
        3: 5,
        4: 3,
        5: 4,
        6: 4,
        7: 4,
        8: 4,
        9: 4,
        10: 4,
      });
    },
  );

  test('search matches English, Tamil, category and keywords safely', () async {
    final fir = await helper.searchTopics('FIR');
    expect(fir.map((t) => t.id), contains(3));

    final tamil = await helper.searchTopics('கைது');
    expect(tamil.map((t) => t.id), contains(25));

    final category = await helper.searchTopics('Women');
    expect(category.map((t) => t.id).toSet(), containsAll([5, 6, 7, 8]));
    expect(category.map((t) => t.categoryId), contains(2));

    final keyword = await helper.searchTopics('helmet');
    expect(keyword.map((t) => t.id), contains(33));

    final tamilKeyword = await helper.searchTopics('ஹெல்மெட்');
    expect(tamilKeyword.map((t) => t.id), contains(33));

    expect(await helper.searchTopics('   '), isEmpty);
    expect(await helper.searchTopics('%'), isEmpty);
    expect(await helper.searchTopics('_'), isEmpty);
    expect(await helper.searchTopics("' OR 1=1 --"), isEmpty);
  });

  test('bookmarks, progress and quiz history persist and aggregate', () async {
    await helper.addBookmark(1);
    await helper.addBookmark(37);
    await helper.addBookmark(1); // idempotent
    expect(await helper.isBookmarked(1), isTrue);
    expect(await helper.getBookmarkedTopicIds(), {1, 37});
    final saved = await helper.getBookmarkedTopics();
    expect(saved.map((t) => t.id).toSet(), {1, 37});

    await helper.markTopicStarted(1);
    await helper.setTopicCompleted(1, true);
    await helper.setTopicCompleted(2, true);
    await helper.markTopicStarted(3);
    expect(await helper.getCompletedTopicIds(), {1, 2});
    expect(await helper.isTopicCompleted(3), isFalse);
    final last = await helper.getLastAccessedTopic();
    expect(last?.id, 3);
    final nextIncomplete = await helper.getNextIncompleteTopic();
    expect(nextIncomplete?.id, 3);

    await helper.saveQuizResult(
      const QuizResult(
        categoryId: 2,
        totalQuestions: 6,
        correctAnswers: 4,
        percentage: 66.67,
        completedAt: '2026-12-20T10:00:00.000Z',
      ),
    );
    await helper.saveQuizResult(
      const QuizResult(
        categoryId: 1,
        totalQuestions: 6,
        correctAnswers: 5,
        percentage: 83.33,
        completedAt: '2026-12-21T10:00:00.000Z',
      ),
    );
    final history = await helper.getQuizResults();
    expect(history, hasLength(2));
    expect(history.first.categoryId, 1);
    expect(history.first.categoryNameEn, 'Personal Safety Rights');
    expect(history.first.completedAtLocal, isNotNull);

    final stats = await helper.getLearningStats();
    expect(stats.totalTopics, 40);
    expect(stats.completedTopics, 2);
    expect(stats.quizAttempts, 2);
    expect(stats.bestScore, closeTo(83.33, 0.01));
    expect(stats.bookmarksCount, 2);
    expect(stats.categoriesStarted, 2);
    expect(stats.completionPercentage, 5.0);

    await helper.removeBookmark(1);
    expect(await helper.isBookmarked(1), isFalse);
    await helper.setTopicCompleted(1, false);
    expect(await helper.getCompletedTopicIds(), {2});
  });

  test('daily tip is stable for a day and rotates', () async {
    final first = await helper.getDailyTip(date: DateTime(2026, 12, 23));
    final again = await helper.getDailyTip(date: DateTime(2026, 12, 23, 20));
    expect(first?.id, again?.id);
    final nextDay = await helper.getDailyTip(date: DateTime(2026, 12, 24));
    expect(nextDay?.id, isNot(first?.id));
  });

  test(
    'reseed is idempotent, restores content and preserves user data',
    () async {
      final db = await helper.database;
      await helper.addBookmark(2);
      await helper.setTopicCompleted(2, true);
      await helper.saveQuizResult(
        const QuizResult(
          categoryId: 3,
          totalQuestions: 6,
          correctAnswers: 3,
          percentage: 50,
          completedAt: '2026-12-22T10:00:00.000Z',
        ),
      );
      await db.update(
        'categories',
        {'name_en': 'Changed'},
        where: 'id = ?',
        whereArgs: [1],
      );

      await helper.reseedForTesting();

      expect((await helper.getCategoryById(1))!.nameEn, isNotEmpty);
      expect((await helper.getCategoryById(1))!.nameEn, isNot('Changed'));
      expect(await helper.getTopicCount(), 40);
      expect(await helper.getQuizQuestions(), hasLength(60));
      expect((await helper.getSafetyTips()), hasLength(12));
      expect(await helper.isBookmarked(2), isTrue);
      expect(await helper.getCompletedTopicIds(), {2});
      expect(await helper.getQuizResults(), hasLength(1));
      expect(
        (await db.query(
          'app_meta',
          where: 'key = ?',
          whereArgs: [DatabaseSeeder.seedVersionKey],
        )).first['value'],
        AppConstants.seedVersion,
      );
    },
  );
}
