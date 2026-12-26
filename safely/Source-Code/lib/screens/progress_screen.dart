import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../localization/generated/app_localizations.dart';
import '../models/category.dart';
import '../providers/content_provider.dart';
import '../providers/preferences_provider.dart';
import '../utils/constants.dart';
import '../widgets/common_widgets.dart';
import 'topic_detail_screen.dart';

/// Aggregated learning and quiz statistics for the learner.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final content = context.watch<ContentProvider>();
    final lang = context.watch<PreferencesProvider>().languageCode;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.progressTitle)),
      body: SafeArea(
        top: false,
        child: Builder(
          builder: (context) {
            if (content.isLoading && !content.hasLoaded) {
              return const Center(child: CircularProgressIndicator());
            }
            if (!content.hasLoaded && content.error != null) {
              return EmptyState(
                icon: Icons.error_outline_rounded,
                title: l10n.loading,
                body: l10n.progressNoActivityBody,
                actionLabel: l10n.retry,
                onAction: content.load,
              );
            }
            final stats = content.stats;
            final percent = stats.completionPercentage
                .clamp(0.0, 100.0)
                .toDouble();
            return RefreshIndicator(
              onRefresh: content.load,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 36),
                children: [
                  _HeroProgress(
                    percent: percent,
                    completed: stats.completedTopics,
                    total: stats.totalTopics,
                  ),
                  if (!stats.hasActivity) ...[
                    const SizedBox(height: 16),
                    AppCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Icon(
                            Icons.rocket_launch_rounded,
                            size: 36,
                            color: theme.colorScheme.secondary,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            l10n.progressNoActivity,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            l10n.progressNoActivityBody,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              height: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              onPressed: () =>
                                  Navigator.of(context)
                                      .popUntil((route) => route.isFirst),
                              icon: const Icon(Icons.explore_rounded),
                              label: Text(l10n.progressExplore),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  SectionHeader(
                    title: l10n.progressOverall,
                    padding: const EdgeInsets.fromLTRB(2, 24, 2, 10),
                  ),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 4,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          mainAxisExtent: 96,
                        ),
                    itemBuilder: (context, index) {
                      final tiles = [
                        _StatTile(
                          icon: Icons.task_alt_rounded,
                          color: AppConstants.success,
                          value:
                              '${stats.completedTopics}/${stats.totalTopics}',
                          label: l10n.progressCompletedTopics,
                        ),
                        _StatTile(
                          icon: Icons.quiz_rounded,
                          color: AppConstants.sky,
                          value: '${stats.quizAttempts}',
                          label: l10n.progressQuizAttempts,
                        ),
                        _StatTile(
                          icon: Icons.emoji_events_rounded,
                          color: AppConstants.warning,
                          value: '${stats.bestScore.round()}%',
                          label: l10n.progressBestScore,
                        ),
                        _StatTile(
                          icon: Icons.bookmark_rounded,
                          color: const Color(0xFFD81B60),
                          value: '${stats.bookmarksCount}',
                          label: l10n.progressBookmarks,
                        ),
                      ];
                      return tiles[index];
                    },
                  ),
                  const SizedBox(height: 12),
                  AppCard(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CategoryIconBadge(iconKey: 'personal', size: 42),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.progressCategoriesStarted,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14.5,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  minHeight: 7,
                                  value: content.categories.isEmpty
                                      ? 0
                                      : stats.categoriesStarted /
                                            content.categories.length,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        Text(
                          '${stats.categoriesStarted}/${content.categories.length}',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SectionHeader(
                    title: l10n.progressByCategory,
                    padding: const EdgeInsets.fromLTRB(2, 24, 2, 10),
                  ),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
                      child: Column(
                        children: [
                          for (
                            var i = 0;
                            i < content.categories.length;
                            i++
                          ) ...[
                            _CategoryProgressRow(
                              category: content.categories[i],
                              content: content,
                              languageCode: lang,
                            ),
                            if (i != content.categories.length - 1)
                              const Divider(height: 1),
                          ],
                        ],
                      ),
                    ),
                  ),
                  if (content.continueTopic != null) ...[
                    SectionHeader(
                      title: l10n.progressContinue,
                      padding: const EdgeInsets.fromLTRB(2, 24, 2, 10),
                    ),
                    TopicCard(
                      topic: content.continueTopic!,
                      languageCode: lang,
                      bookmarked: content.isBookmarked(
                        content.continueTopic!.id,
                      ),
                      completed: content.isCompleted(content.continueTopic!.id),
                      compact: true,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => TopicDetailScreen(
                              topicId: content.continueTopic!.id,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                  const SizedBox(height: 20),
                  SoftBanner(
                    icon: Icons.auto_awesome_rounded,
                    color: AppConstants.sky,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.progressInsightTitle,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.progressInsightBody,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HeroProgress extends StatelessWidget {
  const _HeroProgress({
    required this.percent,
    required this.completed,
    required this.total,
  });

  final double percent;
  final int completed;
  final int total;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppConstants.navyDeep, AppConstants.navy, AppConstants.sky],
          stops: [0.0, 0.55, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: AppConstants.navy.withValues(alpha: 0.22),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 92,
            height: 92,
            child: Stack(
              fit: StackFit.expand,
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: percent / 100,
                  strokeWidth: 9,
                  strokeCap: StrokeCap.round,
                  backgroundColor: Colors.white.withValues(alpha: 0.20),
                  color: Colors.white,
                ),
                Center(
                  child: Text(
                    l10n.progressPercentValue(percent.round()),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 21,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.progressOverall,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.progressCompletedCount(completed, total),
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  l10n.homeProgressTitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12.5,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.color,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppCard(
      padding: const EdgeInsets.all(13),
      radius: 18,
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 19,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontSize: 11,
                    height: 1.25,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryProgressRow extends StatelessWidget {
  const _CategoryProgressRow({
    required this.category,
    required this.content,
    required this.languageCode,
  });

  final Category category;
  final ContentProvider content;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final topics = content.topicsForCategory(category.id);
    final done = content.completedInCategory(category.id);
    final total = topics.length;
    final value = total == 0 ? 0.0 : done / total;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          CategoryIconBadge(iconKey: category.icon, size: 40),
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
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 7),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(minHeight: 6, value: value),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            l10n.progressCompletedCount(done, total),
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: done == total && total > 0
                  ? AppConstants.success
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
