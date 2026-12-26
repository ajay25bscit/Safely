import 'package:flutter/foundation.dart' show ChangeNotifier;

import '../database/database_helper.dart';
import '../models/category.dart';
import '../models/learning_stats.dart';
import '../models/quiz_result.dart';
import '../models/safety_tip.dart';
import '../models/topic.dart';
import '../utils/constants.dart';

/// Holds offline content plus the learner's bookmarks, progress and quiz history.
class ContentProvider extends ChangeNotifier {
  ContentProvider(this._db);

  final DatabaseHelper _db;

  /// The offline database backing this content store.
  DatabaseHelper get database => _db;

  bool _isLoading = true;
  bool _hasLoaded = false;
  String? _error;
  Future<void>? _loadFuture;

  List<Category> _categories = const [];
  List<Topic> _topics = const [];
  Map<int, List<Topic>> _topicsByCategory = const {};
  Map<int, Topic> _topicById = const {};
  List<SafetyTip> _tips = const [];
  SafetyTip? _dailyTip;
  Set<int> _bookmarkedIds = <int>{};
  Set<int> _completedIds = <int>{};
  LearningStats _stats = const LearningStats(
    totalTopics: 0,
    completedTopics: 0,
    quizAttempts: 0,
    bestScore: 0,
    bookmarksCount: 0,
    categoriesStarted: 0,
  );
  List<QuizResult> _quizHistory = const [];
  Topic? _lastAccessedTopic;
  Topic? _nextIncompleteTopic;

  bool get isLoading => _isLoading;
  bool get hasLoaded => _hasLoaded;
  String? get error => _error;
  List<Category> get categories => _categories;
  List<Topic> get topics => _topics;
  List<SafetyTip> get tips => _tips;
  SafetyTip? get dailyTip => _dailyTip;
  LearningStats get stats => _stats;
  List<QuizResult> get quizHistory => _quizHistory;
  Set<int> get bookmarkedIds => _bookmarkedIds;
  Set<int> get completedIds => _completedIds;

  Category? categoryById(int id) {
    for (final category in _categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  Topic? topicById(int id) => _topicById[id];

  List<Topic> topicsForCategory(int categoryId) =>
      _topicsByCategory[categoryId] ?? const [];

  List<Topic> get bookmarkedTopics =>
      _topics.where((topic) => _bookmarkedIds.contains(topic.id)).toList();

  Topic? get featuredTopic =>
      _topicById[AppConstants.featuredTopicId] ??
      (_topics.isEmpty ? null : _topics.first);

  /// Next unfinished topic in a started category, or the last accessed topic.
  Topic? get continueTopic =>
      _nextIncompleteTopic ?? _lastAccessedTopic ?? featuredTopic;

  bool get isContinuing =>
      _lastAccessedTopic != null || _nextIncompleteTopic != null;

  bool isBookmarked(int topicId) => _bookmarkedIds.contains(topicId);

  bool isCompleted(int topicId) => _completedIds.contains(topicId);

  bool isCategoryStarted(int categoryId) =>
      _quizHistory.any((result) => result.categoryId == categoryId) ||
      topicsForCategory(categoryId).any((topic) => isCompleted(topic.id));

  int completedInCategory(int categoryId) =>
      topicsForCategory(categoryId).where((t) => isCompleted(t.id)).length;

  double categoryProgress(int categoryId) {
    final topics = topicsForCategory(categoryId);
    if (topics.isEmpty) return 0;
    return completedInCategory(categoryId) / topics.length;
  }

  int attemptsForCategory(int categoryId) =>
      _quizHistory.where((result) => result.categoryId == categoryId).length;

  double bestScoreForCategory(int categoryId) {
    var best = 0.0;
    for (final result in _quizHistory) {
      if (result.categoryId == categoryId && result.percentage > best) {
        best = result.percentage;
      }
    }
    return best;
  }

  /// Loads all offline content. Safe to call from a RefreshIndicator.
  Future<void> load() {
    final pending = _loadFuture;
    if (pending != null) return pending;
    final future = _loadInternal();
    _loadFuture = future;
    future.whenComplete(() {
      if (identical(_loadFuture, future)) _loadFuture = null;
    });
    return future;
  }

  Future<void> _loadInternal() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final categories = await _db.getCategories();
      final topics = await _db.getAllTopics();
      final tips = await _db.getSafetyTips();
      final dailyTip = await _db.getDailyTip();
      final bookmarked = await _db.getBookmarkedTopicIds();
      final completed = await _db.getCompletedTopicIds();
      final stats = await _db.getLearningStats();
      final history = await _db.getQuizResults(limit: 20);
      final lastAccessed = await _db.getLastAccessedTopic();
      final nextIncomplete = await _db.getNextIncompleteTopic();

      final byCategory = <int, List<Topic>>{};
      final byId = <int, Topic>{};
      for (final topic in topics) {
        byCategory.putIfAbsent(topic.categoryId, () => []).add(topic);
        byId[topic.id] = topic;
      }

      _categories = categories;
      _topics = topics;
      _topicsByCategory = byCategory;
      _topicById = byId;
      _tips = tips;
      _dailyTip = dailyTip;
      _bookmarkedIds = bookmarked;
      _completedIds = completed;
      _stats = stats;
      _quizHistory = history;
      _lastAccessedTopic = lastAccessed;
      _nextIncompleteTopic = nextIncomplete;
      _hasLoaded = true;
    } catch (error) {
      _error = error.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<List<Topic>> searchTopics(String query) => _db.searchTopics(query);

  Future<void> toggleBookmark(int topicId) async {
    if (_bookmarkedIds.contains(topicId)) {
      await _db.removeBookmark(topicId);
      _bookmarkedIds.remove(topicId);
    } else {
      await _db.addBookmark(topicId);
      _bookmarkedIds.add(topicId);
    }
    await _refreshUserData();
    notifyListeners();
  }

  Future<void> markTopicStarted(int topicId) async {
    if (topicId <= 0) return;
    await _db.markTopicStarted(topicId);
    _lastAccessedTopic = await _db.getLastAccessedTopic();
    _nextIncompleteTopic = await _db.getNextIncompleteTopic();
    notifyListeners();
  }

  Future<void> setTopicCompleted(int topicId, bool completed) async {
    await _db.setTopicCompleted(topicId, completed);
    if (completed) {
      _completedIds.add(topicId);
    } else {
      _completedIds.remove(topicId);
    }
    await _refreshUserData();
    notifyListeners();
  }

  Future<void> recordQuizResult(QuizResult result) async {
    await _db.saveQuizResult(result);
    await _refreshUserData();
    notifyListeners();
  }

  Future<void> _refreshUserData() async {
    _stats = await _db.getLearningStats();
    _quizHistory = await _db.getQuizResults(limit: 20);
    _lastAccessedTopic = await _db.getLastAccessedTopic();
    _nextIncompleteTopic = await _db.getNextIncompleteTopic();
  }
}
