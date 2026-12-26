import 'dart:math';

import 'package:flutter/foundation.dart';

import '../database/database_helper.dart';
import '../models/quiz_question.dart';
import '../models/quiz_result.dart';
import 'content_provider.dart';

/// Runs one quiz attempt at a time and saves the result to the local database.
class QuizProvider extends ChangeNotifier {
  QuizProvider(this._db, this._content);

  final DatabaseHelper _db;
  final ContentProvider _content;
  final Random _random = Random();

  bool _loading = false;
  bool _inProgress = false;
  bool _submitting = false;
  bool _finished = false;
  int? _categoryId;
  List<QuizQuestion> _questions = const [];
  int _currentIndex = 0;
  List<int?> _selectedAnswers = <int?>[];
  QuizResult? _lastResult;

  bool get isLoading => _loading;
  bool get inProgress => _inProgress;
  bool get isSubmitting => _submitting;
  bool get isFinished => _finished;
  int? get categoryId => _categoryId;
  List<QuizQuestion> get questions => _questions;
  int get currentIndex => _currentIndex;
  List<int?> get selectedAnswers => _selectedAnswers;
  QuizResult? get lastResult => _lastResult;

  int get total => _questions.length;

  QuizQuestion? get currentQuestion =>
      _inProgress && _currentIndex < _questions.length
      ? _questions[_currentIndex]
      : null;

  int? get selectedAnswer => _currentIndex < _selectedAnswers.length
      ? _selectedAnswers[_currentIndex]
      : null;

  bool get isAnswered => selectedAnswer != null;

  bool get isLastQuestion => _currentIndex >= _questions.length - 1;

  int get correctCount {
    var count = 0;
    for (var i = 0; i < _questions.length && i < _selectedAnswers.length; i++) {
      if (_selectedAnswers[i] == _questions[i].correctAnswer) count++;
    }
    return count;
  }

  Future<void> startQuiz(int categoryId) async {
    _loading = true;
    _inProgress = false;
    _submitting = false;
    _finished = false;
    _categoryId = categoryId;
    _lastResult = null;
    _questions = const [];
    _selectedAnswers = <int?>[];
    _currentIndex = 0;
    notifyListeners();

    try {
      final questions = await _db.getQuizQuestions(categoryId: categoryId);
      final shuffled = questions.toList()..shuffle(_random);
      _questions = List.unmodifiable(shuffled);
      _selectedAnswers = List<int?>.filled(_questions.length, null);
      _currentIndex = 0;
      _inProgress = _questions.isNotEmpty;
    } catch (_) {
      _inProgress = false;
      _questions = const [];
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void selectAnswer(int optionIndex) {
    if (!_inProgress || _submitting || isAnswered) return;
    if (optionIndex < 0 || optionIndex > 3) return;
    _selectedAnswers[_currentIndex] = optionIndex;
    notifyListeners();
  }

  Future<void> next() async {
    if (!_inProgress || _submitting) return;
    if (!isAnswered) return;
    if (_currentIndex < _questions.length - 1) {
      _currentIndex++;
      notifyListeners();
    } else {
      await _finish();
    }
  }

  Future<void> _finish() async {
    if (_submitting || _categoryId == null) return;
    _submitting = true;
    notifyListeners();
    try {
      final totalQuestions = _questions.length;
      final correct = correctCount;
      final percentage = totalQuestions == 0
          ? 0.0
          : double.parse(((correct / totalQuestions) * 100).toStringAsFixed(2));
      final result = QuizResult(
        categoryId: _categoryId!,
        totalQuestions: totalQuestions,
        correctAnswers: correct,
        percentage: percentage,
        completedAt: DateTime.now().toUtc().toIso8601String(),
      );
      await _content.recordQuizResult(result);
      _lastResult = result;
      _inProgress = false;
      _finished = true;
    } finally {
      _submitting = false;
      notifyListeners();
    }
  }

  Future<void> retake() async {
    final category = _categoryId;
    if (category == null) return;
    await startQuiz(category);
  }

  void reset() {
    _loading = false;
    _inProgress = false;
    _submitting = false;
    _finished = false;
    _categoryId = null;
    _questions = const [];
    _selectedAnswers = <int?>[];
    _currentIndex = 0;
    _lastResult = null;
    notifyListeners();
  }
}
