import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../localization/generated/app_localizations.dart';
import '../models/category.dart';
import '../models/quiz_question.dart';
import '../models/quiz_result.dart';
import '../providers/content_provider.dart';
import '../providers/preferences_provider.dart';
import '../providers/quiz_provider.dart';
import '../utils/constants.dart';
import '../utils/formatters.dart';
import '../widgets/common_widgets.dart';
import 'settings_screen.dart';

/// Quiz tab and standalone category quiz route.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, this.initialCategoryId});

  final int? initialCategoryId;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  bool _autoStartPending = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialCategoryId != null) {
      _autoStartPending = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final categoryId = widget.initialCategoryId!;
        context.read<QuizProvider>().startQuiz(categoryId);
        if (mounted) setState(() => _autoStartPending = false);
      });
    }
  }

  Future<void> _confirmExit() async {
    final l10n = AppLocalizations.of(context);
    final quiz = context.read<QuizProvider>();
    final leave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.quizExitTitle),
        content: Text(l10n.quizExitBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.quizExitStay),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.quizExitConfirm),
          ),
        ],
      ),
    );
    if (leave != true || !mounted) return;
    quiz.reset();
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final quiz = context.watch<QuizProvider>();
    final content = context.watch<ContentProvider>();
    final lang = context.watch<PreferencesProvider>().languageCode;
    final busy = quiz.isLoading || _autoStartPending;

    String title;
    if (quiz.inProgress) {
      title = l10n.quizQuestion(quiz.currentIndex + 1, quiz.total);
    } else if (quiz.isFinished) {
      title = l10n.quizResultTitle;
    } else {
      title = l10n.quizTitle;
    }

    return PopScope<Object?>(
      canPop: !quiz.inProgress,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && quiz.inProgress) _confirmExit();
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: !quiz.inProgress,
          leading: quiz.inProgress
              ? IconButton(
                  tooltip: l10n.close,
                  onPressed: _confirmExit,
                  icon: const Icon(Icons.close_rounded),
                )
              : null,
          title: Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: quiz.inProgress ? 15.5 : 20,
            ),
          ),
          actions: [
            if (!quiz.inProgress && !quiz.isFinished)
              IconButton(
                tooltip: l10n.settingsTitle,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const SettingsScreen(),
                  ),
                ),
                icon: const Icon(Icons.settings_rounded),
              ),
            if (!quiz.inProgress && !quiz.isFinished) const SizedBox(width: 6),
          ],
        ),
        body: SafeArea(
          top: false,
          child: Builder(
            builder: (context) {
              if (busy) {
                return const Center(child: CircularProgressIndicator());
              }
              if (quiz.inProgress) {
                return _ActiveQuizView(quiz: quiz, languageCode: lang);
              }
              if (quiz.isFinished && quiz.lastResult != null) {
                return _QuizResultView(
                  quiz: quiz,
                  content: content,
                  languageCode: lang,
                );
              }
              return _QuizSelectionView(
                quiz: quiz,
                content: content,
                languageCode: lang,
              );
            },
          ),
        ),
      ),
    );
  }
}

class _QuizSelectionView extends StatelessWidget {
  const _QuizSelectionView({
    required this.quiz,
    required this.content,
    required this.languageCode,
  });

  final QuizProvider quiz;
  final ContentProvider content;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    if (content.isLoading && !content.hasLoaded) {
      return const Center(child: CircularProgressIndicator());
    }
    if (!content.hasLoaded && content.error != null) {
      return EmptyState(
        icon: Icons.error_outline_rounded,
        title: l10n.errorTitle,
        body: l10n.errorBody,
        actionLabel: l10n.retry,
        onAction: content.load,
      );
    }

    final stats = content.stats;
    final history = content.quizHistory;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
      children: [
        Text(
          l10n.quizSubtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: cs.onSurfaceVariant,
            height: 1.5,
            fontSize: 14,
          ),
        ),
        if (stats.quizAttempts > 0) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppConstants.navyDeep,
                  AppConstants.navy,
                  AppConstants.sky,
                ],
                stops: [0.0, 0.55, 1.0],
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.emoji_events_rounded,
                    color: Colors.white,
                    size: 23,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.quizBest(stats.bestScore.round()),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        l10n.quizAttempts(stats.quizAttempts),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.w500,
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  l10n.quizPercentage(stats.bestScore.round()),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 26,
                  ),
                ),
              ],
            ),
          ),
        ],
        SectionHeader(
          title: l10n.quizChooseCategory,
          padding: const EdgeInsets.fromLTRB(2, 22, 2, 10),
        ),
        for (final category in content.categories) ...[
          _QuizCategoryCard(
            category: category,
            quiz: quiz,
            content: content,
            languageCode: languageCode,
          ),
          const SizedBox(height: 10),
        ],
        SectionHeader(
          title: l10n.quizHistory,
          padding: const EdgeInsets.fromLTRB(2, 22, 2, 10),
        ),
        if (history.isEmpty)
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.history_rounded,
                  color: cs.onSurfaceVariant,
                  size: 21,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.quizNoHistory,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: cs.onSurfaceVariant,
                      height: 1.5,
                      fontSize: 12.8,
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          for (final result in history.take(8)) ...[
            _HistoryCard(result: result, languageCode: languageCode),
            const SizedBox(height: 10),
          ],
      ],
    );
  }
}

class _QuizCategoryCard extends StatelessWidget {
  const _QuizCategoryCard({
    required this.category,
    required this.quiz,
    required this.content,
    required this.languageCode,
  });

  final Category category;
  final QuizProvider quiz;
  final ContentProvider content;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final visual = categoryVisual(category.icon);
    final attempts = content.attemptsForCategory(category.id);
    final best = content.bestScoreForCategory(category.id);
    final details = attempts > 0
        ? '${l10n.quizCategoryDesc(6)}  •  ${l10n.quizBest(best.round())}'
        : l10n.quizCategoryDesc(6);

    return Semantics(
      button: true,
      label: '${l10n.quizStart}: ${category.name(languageCode)}',
      child: AppCard(
        onTap: quiz.isLoading ? null : () => quiz.startQuiz(category.id),
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            CategoryIconBadge(iconKey: category.icon, size: 48, iconSize: 25),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name(languageCode),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: 14.5,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    details,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: cs.onSurfaceVariant,
                      fontSize: 12,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: visual.color.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                color: visual.color,
                size: 23,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.result, required this.languageCode});

  final QuizResult result;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final percent = result.percentage.round();
    final color = percent >= 80
        ? AppConstants.success
        : percent >= 50
        ? AppConstants.sky
        : AppConstants.warning;
    final isDark = theme.brightness == Brightness.dark;
    final tint = isDark ? Color.lerp(color, Colors.white, 0.28)! : color;
    final name = result.categoryName(languageCode);

    return AppCard(
      padding: const EdgeInsets.all(13),
      radius: 18,
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: isDark ? 0.20 : 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              '$percent%',
              style: TextStyle(
                color: tint,
                fontWeight: FontWeight.w800,
                fontSize: 13.5,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.8,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  Formatters.dateTime(result.completedAt, languageCode),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: cs.onSurfaceVariant,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${result.correctAnswers}/${result.totalQuestions}',
            style: theme.textTheme.labelMedium?.copyWith(
              color: cs.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActiveQuizView extends StatelessWidget {
  const _ActiveQuizView({required this.quiz, required this.languageCode});

  final QuizProvider quiz;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final question = quiz.currentQuestion;
    if (question == null) return const SizedBox.shrink();
    final content = context.watch<ContentProvider>();
    final category = content.categoryById(question.categoryId);
    final options = question.options(languageCode);
    final selected = quiz.selectedAnswer;
    final answered = quiz.isAnswered;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  minHeight: 7,
                  value: quiz.total == 0
                      ? 0
                      : (quiz.currentIndex + 1) / quiz.total,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  if (category != null) ...[
                    CategoryIconBadge(
                      iconKey: category.icon,
                      size: 32,
                      iconSize: 17,
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: Text(
                      category?.name(languageCode) ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: cs.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    '${quiz.currentIndex + 1}/${quiz.total}',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: cs.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            key: ValueKey<int>(quiz.currentIndex),
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppCard(
                  padding: const EdgeInsets.all(18),
                  child: Text(
                    question.question(languageCode),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 17,
                      height: 1.55,
                      letterSpacing: -0.1,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                for (var i = 0; i < options.length; i++) ...[
                  _OptionTile(
                    optionIndex: i,
                    text: options[i],
                    selectedIndex: selected,
                    correctIndex: question.correctAnswer,
                    answered: answered,
                    onTap: () => quiz.selectAnswer(i),
                  ),
                  if (i != options.length - 1) const SizedBox(height: 10),
                ],
                if (answered) ...[
                  const SizedBox(height: 16),
                  _ExplanationPanel(
                    question: question,
                    selectedIndex: selected,
                    languageCode: languageCode,
                  ),
                ],
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!answered)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    l10n.quizSelectAnswer,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: cs.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                ),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: answered && !quiz.isSubmitting
                      ? () {
                          quiz.next();
                        }
                      : null,
                  icon: quiz.isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(
                          quiz.isLastQuestion
                              ? Icons.flag_rounded
                              : Icons.arrow_forward_rounded,
                        ),
                  label: Text(
                    quiz.isLastQuestion ? l10n.quizFinish : l10n.quizNext,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.optionIndex,
    required this.text,
    required this.selectedIndex,
    required this.correctIndex,
    required this.answered,
    required this.onTap,
  });

  final int optionIndex;
  final String text;
  final int? selectedIndex;
  final int correctIndex;
  final bool answered;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final isCorrect = optionIndex == correctIndex;
    final isSelected = optionIndex == selectedIndex;
    final showCorrect = answered && isCorrect;
    final showWrong = answered && isSelected && !isCorrect;
    final letter = String.fromCharCode(65 + optionIndex);

    final Color borderColor;
    final Color backgroundColor;
    final Color badgeColor;
    final Color badgeForeground;
    if (showCorrect) {
      borderColor = AppConstants.success;
      backgroundColor = AppConstants.success.withValues(
        alpha: isDark ? 0.18 : 0.10,
      );
      badgeColor = AppConstants.success;
      badgeForeground = Colors.white;
    } else if (showWrong) {
      borderColor = cs.error;
      backgroundColor = cs.error.withValues(alpha: isDark ? 0.16 : 0.09);
      badgeColor = cs.error;
      badgeForeground = isDark ? const Color(0xFF2B0000) : Colors.white;
    } else {
      borderColor = cs.outlineVariant;
      backgroundColor = theme.cardTheme.color ?? cs.surface;
      badgeColor = cs.primary.withValues(alpha: 0.10);
      badgeForeground = cs.primary;
    }

    return Semantics(
      button: !answered,
      selected: isSelected,
      label: '$letter. $text',
      child: Material(
        color: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: borderColor,
            width: (showCorrect || showWrong) ? 1.6 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: answered ? null : onTap,
          child: Padding(
            padding: const EdgeInsets.all(13),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: badgeColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: showCorrect
                      ? Icon(
                          Icons.check_rounded,
                          size: 18,
                          color: badgeForeground,
                        )
                      : showWrong
                      ? Icon(
                          Icons.close_rounded,
                          size: 18,
                          color: badgeForeground,
                        )
                      : Text(
                          letter,
                          style: TextStyle(
                            color: badgeForeground,
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    text,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: 13.8,
                      height: 1.45,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (showCorrect)
                  const Padding(
                    padding: EdgeInsets.only(left: 6),
                    child: Icon(
                      Icons.check_circle_rounded,
                      color: AppConstants.success,
                      size: 20,
                    ),
                  )
                else if (showWrong)
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: Icon(
                      Icons.cancel_rounded,
                      color: cs.error,
                      size: 20,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ExplanationPanel extends StatelessWidget {
  const _ExplanationPanel({
    required this.question,
    required this.selectedIndex,
    required this.languageCode,
  });

  final QuizQuestion question;
  final int? selectedIndex;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final isCorrect = selectedIndex == question.correctAnswer;
    final color = isCorrect ? AppConstants.success : cs.error;
    final effective = isDark ? Color.lerp(color, Colors.white, 0.18)! : color;
    final options = question.options(languageCode);
    final correctText = question.correctAnswer < options.length
        ? options[question.correctAnswer]
        : '';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.14 : 0.085),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded,
                color: effective,
                size: 22,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isCorrect ? l10n.quizCorrect : l10n.quizIncorrect,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: effective,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
          if (!isCorrect) ...[
            const SizedBox(height: 8),
            Text(
              l10n.quizCorrectAnswer(correctText),
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w700,
                height: 1.45,
                fontSize: 13,
              ),
            ),
          ],
          const SizedBox(height: 12),
          Divider(height: 1, color: color.withValues(alpha: 0.22)),
          const SizedBox(height: 12),
          Text(
            l10n.quizExplanation,
            style: theme.textTheme.labelSmall?.copyWith(
              color: cs.onSurfaceVariant,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.25,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            question.explanation(languageCode),
            style: theme.textTheme.bodySmall?.copyWith(
              height: 1.55,
              fontSize: 13.2,
              color: cs.onSurface.withValues(alpha: 0.88),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizResultView extends StatelessWidget {
  const _QuizResultView({
    required this.quiz,
    required this.content,
    required this.languageCode,
  });

  final QuizProvider quiz;
  final ContentProvider content;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final result = quiz.lastResult!;
    final percent = result.percentage.round();
    final message = percent >= 80
        ? l10n.quizGreat
        : percent >= 50
        ? l10n.quizGood
        : l10n.quizKeepLearning;
    final category = content.categoryById(result.categoryId);
    final categoryName =
        category?.name(languageCode) ?? result.categoryName(languageCode);
    final date = Formatters.dateTime(result.completedAt, languageCode);
    final meta = categoryName.isEmpty ? date : '$categoryName  •  $date';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppConstants.navyDeep,
                AppConstants.navy,
                AppConstants.sky,
              ],
              stops: [0.0, 0.55, 1.0],
            ),
            boxShadow: [
              BoxShadow(
                color: AppConstants.navy.withValues(alpha: 0.24),
                blurRadius: 22,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.emoji_events_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.quizResultTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.quizPercentage(percent),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 46,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.quizScore(result.correctAnswers, result.totalQuestions),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13.5,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                meta,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 11.5,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 11,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () {
              quiz.retake();
            },
            icon: const Icon(Icons.refresh_rounded, size: 19),
            label: Text(l10n.quizRetake),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: quiz.reset,
            icon: const Icon(Icons.grid_view_rounded, size: 18),
            label: Text(l10n.quizBackToQuiz),
          ),
        ),
        SectionHeader(
          title: l10n.quizReviewAnswers,
          padding: const EdgeInsets.fromLTRB(2, 24, 2, 6),
        ),
        Text(
          l10n.quizReviewNote,
          style: theme.textTheme.bodySmall?.copyWith(
            color: cs.onSurfaceVariant,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 12),
        for (var i = 0; i < quiz.questions.length; i++) ...[
          _ReviewCard(
            index: i,
            question: quiz.questions[i],
            selectedIndex: i < quiz.selectedAnswers.length
                ? quiz.selectedAnswers[i]
                : null,
            languageCode: languageCode,
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.index,
    required this.question,
    required this.selectedIndex,
    required this.languageCode,
  });

  final int index;
  final QuizQuestion question;
  final int? selectedIndex;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final options = question.options(languageCode);
    final isCorrect = selectedIndex == question.correctAnswer;
    final color = isCorrect ? AppConstants.success : cs.error;
    final selectedText =
        selectedIndex != null && selectedIndex! < options.length
        ? options[selectedIndex!]
        : '-';
    final correctText = question.correctAnswer < options.length
        ? options[question.correctAnswer]
        : '';

    return AppCard(
      padding: const EdgeInsets.all(16),
      radius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isCorrect ? Icons.check_rounded : Icons.close_rounded,
                  color: color,
                  size: 17,
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    '${index + 1}. ${question.question(languageCode)}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      height: 1.45,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            l10n.quizYourAnswer(selectedText),
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: isCorrect ? AppConstants.success : cs.error,
              height: 1.45,
              fontSize: 12.8,
            ),
          ),
          if (!isCorrect) ...[
            const SizedBox(height: 4),
            Text(
              l10n.quizCorrectAnswer(correctText),
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppConstants.success,
                height: 1.45,
                fontSize: 12.8,
              ),
            ),
          ],
          const SizedBox(height: 10),
          Divider(height: 1, color: cs.outlineVariant),
          const SizedBox(height: 10),
          Text(
            l10n.quizExplanation,
            style: theme.textTheme.labelSmall?.copyWith(
              color: cs.onSurfaceVariant,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            question.explanation(languageCode),
            style: theme.textTheme.bodySmall?.copyWith(
              color: cs.onSurfaceVariant,
              height: 1.5,
              fontSize: 12.8,
            ),
          ),
        ],
      ),
    );
  }
}
