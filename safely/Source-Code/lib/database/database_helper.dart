import 'dart:async';

import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/category.dart';
import '../models/learning_stats.dart';
import '../models/quiz_question.dart';
import '../models/quiz_result.dart';
import '../models/safety_tip.dart';
import '../models/topic.dart';
import '../utils/constants.dart';
import 'database_seeder.dart';

/// Single access point for the offline SQLite database `safely.db`.
///
/// All user-supplied strings are passed as bind parameters. The singleton is
/// available as [DatabaseHelper.instance]; tests can create an isolated helper
/// with [DatabaseHelper.forTesting].
class DatabaseHelper {
  static DatabaseHelper instance = DatabaseHelper._();

  DatabaseHelper._() : _overridePath = null;

  /// Creates an independent helper that opens the database at [path].
  factory DatabaseHelper.forTesting(String path) =>
      DatabaseHelper._internal(path);

  DatabaseHelper._internal(this._overridePath);

  final String? _overridePath;
  Database? _database;
  Future<Database>? _opening;

  static const String _topicSelect = '''
SELECT t.*, c.name_en AS category_name_en, c.name_ta AS category_name_ta
FROM topics t
INNER JOIN categories c ON c.id = t.category_id
''';

  static const String _escapeClause = r"ESCAPE '\'";

  static List<String> get _schemaStatements => const [
    '''
CREATE TABLE categories (
  id INTEGER PRIMARY KEY,
  name_en TEXT NOT NULL,
  name_ta TEXT NOT NULL,
  description_en TEXT NOT NULL DEFAULT '',
  description_ta TEXT NOT NULL DEFAULT '',
  icon TEXT NOT NULL DEFAULT 'personal',
  sort_order INTEGER NOT NULL DEFAULT 0
)
''',
    '''
CREATE TABLE topics (
  id INTEGER PRIMARY KEY,
  category_id INTEGER NOT NULL,
  title_en TEXT NOT NULL,
  title_ta TEXT NOT NULL,
  introduction_en TEXT NOT NULL DEFAULT '',
  introduction_ta TEXT NOT NULL DEFAULT '',
  meaning_en TEXT NOT NULL DEFAULT '',
  meaning_ta TEXT NOT NULL DEFAULT '',
  rights_en TEXT NOT NULL DEFAULT '',
  rights_ta TEXT NOT NULL DEFAULT '',
  example_en TEXT NOT NULL DEFAULT '',
  example_ta TEXT NOT NULL DEFAULT '',
  actions_en TEXT NOT NULL DEFAULT '',
  actions_ta TEXT NOT NULL DEFAULT '',
  next_steps_en TEXT NOT NULL DEFAULT '',
  next_steps_ta TEXT NOT NULL DEFAULT '',
  precautions_en TEXT NOT NULL DEFAULT '',
  precautions_ta TEXT NOT NULL DEFAULT '',
  source_reference TEXT NOT NULL DEFAULT '',
  last_reviewed TEXT NOT NULL DEFAULT '',
  keywords_en TEXT NOT NULL DEFAULT '',
  keywords_ta TEXT NOT NULL DEFAULT '',
  sort_order INTEGER NOT NULL DEFAULT 0,
  FOREIGN KEY (category_id) REFERENCES categories (id) ON DELETE CASCADE
)
''',
    '''
CREATE TABLE bookmarks (
  topic_id INTEGER PRIMARY KEY,
  created_at TEXT NOT NULL,
  FOREIGN KEY (topic_id) REFERENCES topics (id) ON DELETE CASCADE
)
''',
    '''
CREATE TABLE quiz_questions (
  id INTEGER PRIMARY KEY,
  category_id INTEGER NOT NULL,
  question_en TEXT NOT NULL,
  question_ta TEXT NOT NULL,
  option1_en TEXT NOT NULL,
  option2_en TEXT NOT NULL,
  option3_en TEXT NOT NULL,
  option4_en TEXT NOT NULL,
  option1_ta TEXT NOT NULL,
  option2_ta TEXT NOT NULL,
  option3_ta TEXT NOT NULL,
  option4_ta TEXT NOT NULL,
  correct_answer INTEGER NOT NULL CHECK (correct_answer BETWEEN 0 AND 3),
  explanation_en TEXT NOT NULL DEFAULT '',
  explanation_ta TEXT NOT NULL DEFAULT '',
  FOREIGN KEY (category_id) REFERENCES categories (id) ON DELETE CASCADE
)
''',
    '''
CREATE TABLE quiz_results (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  category_id INTEGER NOT NULL,
  total_questions INTEGER NOT NULL,
  correct_answers INTEGER NOT NULL,
  percentage REAL NOT NULL,
  completed_at TEXT NOT NULL,
  FOREIGN KEY (category_id) REFERENCES categories (id) ON DELETE CASCADE
)
''',
    '''
CREATE TABLE learning_progress (
  topic_id INTEGER PRIMARY KEY,
  is_completed INTEGER NOT NULL DEFAULT 0 CHECK (is_completed IN (0, 1)),
  started_at TEXT NOT NULL,
  completed_at TEXT,
  updated_at TEXT NOT NULL,
  FOREIGN KEY (topic_id) REFERENCES topics (id) ON DELETE CASCADE
)
''',
    '''
CREATE TABLE safety_tips (
  id INTEGER PRIMARY KEY,
  title_en TEXT NOT NULL,
  title_ta TEXT NOT NULL,
  description_en TEXT NOT NULL DEFAULT '',
  description_ta TEXT NOT NULL DEFAULT ''
)
''',
    '''
CREATE TABLE app_meta (
  key TEXT PRIMARY KEY,
  value TEXT NOT NULL
)
''',
    'CREATE INDEX idx_topics_category_id ON topics (category_id)',
    'CREATE INDEX idx_quiz_questions_category_id '
        'ON quiz_questions (category_id)',
    'CREATE INDEX idx_quiz_results_category_id '
        'ON quiz_results (category_id)',
    'CREATE INDEX idx_quiz_results_completed_at '
        'ON quiz_results (completed_at)',
    'CREATE INDEX idx_bookmarks_created_at ON bookmarks (created_at)',
    'CREATE INDEX idx_learning_progress_completed '
        'ON learning_progress (is_completed, updated_at)',
  ];

  Future<Database> get database async {
    final existing = _database;
    if (existing != null && existing.isOpen) return existing;
    final pending = _opening;
    if (pending != null) return pending;
    final future = _openDatabase();
    _opening = future;
    try {
      final db = await future;
      _database = db;
      return db;
    } finally {
      _opening = null;
    }
  }

  Future<Database> _openDatabase() async {
    final path =
        _overridePath ??
        p.join(await getDatabasesPath(), AppConstants.databaseName);
    final db = await openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onConfigure: _onConfigure,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
    await DatabaseSeeder.seedIfNeeded(db);
    return db;
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _onCreate(Database db, int version) async {
    for (final statement in _schemaStatements) {
      await db.execute(statement);
    }
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Version 1 is the initial schema. Future releases should add incremental
    // migrations here; DatabaseSeeder runs after open and updates content.
  }

  Future<void> close() async {
    final db = _database;
    _database = null;
    if (db != null && db.isOpen) {
      await db.close();
    }
  }

  static String _now() => DateTime.now().toUtc().toIso8601String();

  // ------------------------------------------------------------------ meta

  Future<String?> getMeta(String key) async {
    final db = await database;
    final rows = await db.query(
      'app_meta',
      columns: ['value'],
      where: 'key = ?',
      whereArgs: [key],
      limit: 1,
    );
    return rows.isEmpty ? null : rows.first['value'] as String?;
  }

  /// Used by database tests to force a re-seed pass.
  Future<void> reseedForTesting() async {
    final db = await database;
    await db.delete(
      'app_meta',
      where: 'key = ?',
      whereArgs: [DatabaseSeeder.seedVersionKey],
    );
    await DatabaseSeeder.seedIfNeeded(db);
  }

  // ------------------------------------------------------------ categories

  Future<List<Category>> getCategories() async {
    final db = await database;
    final rows = await db.rawQuery('''
SELECT c.*, COUNT(t.id) AS topic_count
FROM categories c
LEFT JOIN topics t ON t.category_id = c.id
GROUP BY c.id
ORDER BY c.sort_order ASC, c.id ASC
''');
    return rows.map(Category.fromMap).toList(growable: false);
  }

  Future<Category?> getCategoryById(int id) async {
    final db = await database;
    final rows = await db.rawQuery(
      '''
SELECT c.*, COUNT(t.id) AS topic_count
FROM categories c
LEFT JOIN topics t ON t.category_id = c.id
WHERE c.id = ?
GROUP BY c.id
LIMIT 1
''',
      [id],
    );
    return rows.isEmpty ? null : Category.fromMap(rows.first);
  }

  // ---------------------------------------------------------------- topics

  Future<List<Topic>> getTopicsByCategory(int categoryId) async {
    final db = await database;
    final rows = await db.rawQuery(
      '$_topicSelect WHERE t.category_id = ? '
      'ORDER BY t.sort_order ASC, t.id ASC',
      [categoryId],
    );
    return rows.map(Topic.fromMap).toList(growable: false);
  }

  Future<Topic?> getTopicById(int id) async {
    final db = await database;
    final rows = await db.rawQuery('$_topicSelect WHERE t.id = ? LIMIT 1', [
      id,
    ]);
    return rows.isEmpty ? null : Topic.fromMap(rows.first);
  }

  Future<List<Topic>> getAllTopics() async {
    final db = await database;
    final rows = await db.rawQuery(
      '$_topicSelect ORDER BY c.sort_order ASC, t.sort_order ASC, t.id ASC',
    );
    return rows.map(Topic.fromMap).toList(growable: false);
  }

  Future<int> getTopicCount() async {
    final db = await database;
    final rows = await db.rawQuery('SELECT COUNT(*) AS count FROM topics');
    return Sqflite.firstIntValue(rows) ?? 0;
  }

  /// Searches English and Tamil titles, category names and keywords.
  Future<List<Topic>> searchTopics(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return const [];
    final db = await database;
    final pattern = '%${escapeLikePattern(trimmed)}%';
    final rows = await db.rawQuery(
      '''
$_topicSelect
WHERE t.title_en LIKE ? $_escapeClause
   OR t.title_ta LIKE ? $_escapeClause
   OR c.name_en LIKE ? $_escapeClause
   OR c.name_ta LIKE ? $_escapeClause
   OR t.keywords_en LIKE ? $_escapeClause
   OR t.keywords_ta LIKE ? $_escapeClause
ORDER BY c.sort_order ASC, t.sort_order ASC, t.id ASC
''',
      [pattern, pattern, pattern, pattern, pattern, pattern],
    );
    return rows.map(Topic.fromMap).toList(growable: false);
  }

  // ------------------------------------------------------------------ tips

  Future<List<SafetyTip>> getSafetyTips() async {
    final db = await database;
    final rows = await db.query('safety_tips', orderBy: 'id ASC');
    return rows.map(SafetyTip.fromMap).toList(growable: false);
  }

  /// Returns a tip for the day. The same tip is shown throughout a local day.
  Future<SafetyTip?> getDailyTip({DateTime? date}) async {
    final tips = await getSafetyTips();
    if (tips.isEmpty) return null;
    final day = date ?? DateTime.now();
    final startOfYear = DateTime(day.year, 1, 1);
    final dayOfYear = day.difference(startOfYear).inDays;
    return tips[dayOfYear % tips.length];
  }

  // ------------------------------------------------------------- bookmarks

  Future<void> addBookmark(int topicId) async {
    final db = await database;
    await db.insert('bookmarks', {
      'topic_id': topicId,
      'created_at': _now(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> removeBookmark(int topicId) async {
    final db = await database;
    await db.delete('bookmarks', where: 'topic_id = ?', whereArgs: [topicId]);
  }

  Future<bool> isBookmarked(int topicId) async {
    final db = await database;
    final rows = await db.query(
      'bookmarks',
      columns: ['topic_id'],
      where: 'topic_id = ?',
      whereArgs: [topicId],
      limit: 1,
    );
    return rows.isNotEmpty;
  }

  Future<Set<int>> getBookmarkedTopicIds() async {
    final db = await database;
    final rows = await db.query('bookmarks', columns: ['topic_id']);
    return rows.map((row) => row['topic_id'] as int).toSet();
  }

  Future<List<Topic>> getBookmarkedTopics() async {
    final db = await database;
    final rows = await db.rawQuery('''
$_topicSelect
INNER JOIN bookmarks b ON b.topic_id = t.id
ORDER BY b.created_at DESC, t.id ASC
''');
    return rows.map(Topic.fromMap).toList(growable: false);
  }

  // ------------------------------------------------------- learning progress

  /// Records that a learner opened a topic without changing its completed flag.
  Future<void> markTopicStarted(int topicId) async {
    final db = await database;
    final now = _now();
    final updated = await db.rawUpdate(
      'UPDATE learning_progress SET updated_at = ? WHERE topic_id = ?',
      [now, topicId],
    );
    if (updated == 0) {
      await db.insert('learning_progress', {
        'topic_id': topicId,
        'is_completed': 0,
        'started_at': now,
        'completed_at': null,
        'updated_at': now,
      }, conflictAlgorithm: ConflictAlgorithm.ignore);
    }
  }

  Future<void> setTopicCompleted(int topicId, bool completed) async {
    final db = await database;
    final now = _now();
    final updated = await db.rawUpdate(
      'UPDATE learning_progress SET is_completed = ?, completed_at = ?, '
      'updated_at = ? WHERE topic_id = ?',
      [completed ? 1 : 0, completed ? now : null, now, topicId],
    );
    if (updated == 0) {
      await db.insert('learning_progress', {
        'topic_id': topicId,
        'is_completed': completed ? 1 : 0,
        'started_at': now,
        'completed_at': completed ? now : null,
        'updated_at': now,
      });
    }
  }

  Future<bool> isTopicCompleted(int topicId) async {
    final db = await database;
    final rows = await db.query(
      'learning_progress',
      columns: ['is_completed'],
      where: 'topic_id = ? AND is_completed = 1',
      whereArgs: [topicId],
      limit: 1,
    );
    return rows.isNotEmpty;
  }

  Future<Set<int>> getCompletedTopicIds() async {
    final db = await database;
    final rows = await db.query(
      'learning_progress',
      columns: ['topic_id'],
      where: 'is_completed = 1',
    );
    return rows.map((row) => row['topic_id'] as int).toSet();
  }

  /// Most recently opened or completed topic, used for "Continue learning".
  Future<Topic?> getLastAccessedTopic() async {
    final db = await database;
    final rows = await db.rawQuery('''
$_topicSelect
INNER JOIN learning_progress lp ON lp.topic_id = t.id
ORDER BY lp.updated_at DESC, t.id ASC
LIMIT 1
''');
    return rows.isEmpty ? null : Topic.fromMap(rows.first);
  }

  /// Nearest incomplete topic in categories the learner has already started.
  Future<Topic?> getNextIncompleteTopic() async {
    final db = await database;
    final rows = await db.rawQuery('''
$_topicSelect
WHERE t.category_id IN (
  SELECT DISTINCT t2.category_id
  FROM topics t2
  INNER JOIN learning_progress lp2 ON lp2.topic_id = t2.id
)
AND t.id NOT IN (
  SELECT topic_id FROM learning_progress WHERE is_completed = 1
)
ORDER BY c.sort_order ASC, t.sort_order ASC, t.id ASC
LIMIT 1
''');
    return rows.isEmpty ? null : Topic.fromMap(rows.first);
  }

  // ------------------------------------------------------------------ quiz

  Future<List<QuizQuestion>> getQuizQuestions({int? categoryId}) async {
    final db = await database;
    final rows = await db.query(
      'quiz_questions',
      where: categoryId == null ? null : 'category_id = ?',
      whereArgs: categoryId == null ? null : [categoryId],
      orderBy: 'category_id ASC, id ASC',
    );
    return rows.map(QuizQuestion.fromMap).toList(growable: false);
  }

  Future<int> saveQuizResult(QuizResult result) async {
    final db = await database;
    return db.insert('quiz_results', {
      'category_id': result.categoryId,
      'total_questions': result.totalQuestions,
      'correct_answers': result.correctAnswers,
      'percentage': result.percentage,
      'completed_at': result.completedAt,
    });
  }

  Future<List<QuizResult>> getQuizResults({int? limit}) async {
    final db = await database;
    final rows = await db.rawQuery('''
SELECT r.*, c.name_en AS category_name_en, c.name_ta AS category_name_ta
FROM quiz_results r
INNER JOIN categories c ON c.id = r.category_id
ORDER BY r.completed_at DESC, r.id DESC
${limit == null ? '' : 'LIMIT ?'}
''', limit == null ? null : [limit]);
    return rows.map(QuizResult.fromMap).toList(growable: false);
  }

  Future<double> getBestQuizScore({int? categoryId}) async {
    final db = await database;
    final rows = await db.rawQuery(
      'SELECT MAX(percentage) AS best FROM quiz_results'
      '${categoryId == null ? '' : ' WHERE category_id = ?'}',
      categoryId == null ? null : [categoryId],
    );
    return ((rows.first['best'] as num?) ?? 0).toDouble();
  }

  Future<void> clearQuizHistory() async {
    final db = await database;
    await db.delete('quiz_results');
  }

  // ----------------------------------------------------------------- stats

  Future<LearningStats> getLearningStats() async {
    final db = await database;
    return db.transaction((txn) async {
      Future<int> scalar(String sql) async {
        final rows = await txn.rawQuery(sql);
        return Sqflite.firstIntValue(rows) ?? 0;
      }

      final totalTopics = await scalar('SELECT COUNT(*) FROM topics');
      final completedTopics = await scalar(
        'SELECT COUNT(*) FROM learning_progress '
        'WHERE is_completed = 1',
      );
      final quizAttempts = await scalar('SELECT COUNT(*) FROM quiz_results');
      final bookmarksCount = await scalar('SELECT COUNT(*) FROM bookmarks');
      final categoriesStarted = await scalar('''
SELECT COUNT(*) FROM (
  SELECT t.category_id AS category_id
  FROM learning_progress lp
  INNER JOIN topics t ON t.id = lp.topic_id
  WHERE lp.is_completed = 1
  UNION
  SELECT category_id FROM quiz_results
)
''');
      final bestRows = await txn.rawQuery(
        'SELECT COALESCE(MAX(percentage), 0) AS best FROM quiz_results',
      );
      final bestScore = ((bestRows.first['best'] as num?) ?? 0).toDouble();
      return LearningStats(
        totalTopics: totalTopics,
        completedTopics: completedTopics,
        quizAttempts: quizAttempts,
        bestScore: bestScore,
        bookmarksCount: bookmarksCount,
        categoriesStarted: categoriesStarted,
      );
    });
  }
}
