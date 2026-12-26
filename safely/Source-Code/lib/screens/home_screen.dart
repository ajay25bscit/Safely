import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../localization/generated/app_localizations.dart';
import '../models/category.dart';
import '../models/safety_tip.dart';
import '../models/topic.dart';
import '../providers/content_provider.dart';
import '../providers/preferences_provider.dart';
import '../utils/constants.dart';
import '../widgets/common_widgets.dart';
import '../widgets/shield_logo.dart';
import 'category_topics_screen.dart';
import 'progress_screen.dart';
import 'search_screen.dart';
import 'settings_screen.dart';
import 'topic_detail_screen.dart';

/// Home dashboard with search, progress, tips, featured and category shortcuts.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenLearn,
    required this.onOpenQuiz,
    required this.onOpenEmergency,
  });

  final VoidCallback onOpenLearn;
  final VoidCallback onOpenQuiz;
  final VoidCallback onOpenEmergency;

  void _openSearch(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const SearchScreen()));
  }

  void _openProgress(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const ProgressScreen()));
  }

  void _openSettings(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const SettingsScreen()));
  }

  void _openTopic(BuildContext context, int topicId) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(topicId: topicId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final content = context.watch<ContentProvider>();
    final lang = context.watch<PreferencesProvider>().languageCode;

    return Scaffold(
      body: SafeArea(
        child: Builder(
          builder: (context) {
            if (content.isLoading && !content.hasLoaded) {
              return const Center(child: CircularProgressIndicator());
            }
            if (!content.hasLoaded && content.error != null) {
              return EmptyState(
                icon: Icons.wifi_off_rounded,
                title: l10n.errorTitle,
                body: l10n.errorBody,
                actionLabel: l10n.retry,
                onAction: content.load,
              );
            }

            final stats = content.stats;
            final featured = content.featuredTopic;
            final tip = content.dailyTip;
            final continueTopic = content.continueTopic;
            final percent = (stats.completionPercentage.clamp(0, 100)) / 100;

            return RefreshIndicator(
              onRefresh: content.load,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
                children: [
                  Row(
                    children: [
                      SafelyWordmark(
                        fontSize: 23,
                        onDark: theme.brightness == Brightness.dark,
                      ),
                      const Spacer(),
                      _HeaderButton(
                        icon: Icons.insights_rounded,
                        tooltip: l10n.progressTitle,
                        onTap: () => _openProgress(context),
                      ),
                      const SizedBox(width: 6),
                      _HeaderButton(
                        icon: Icons.settings_rounded,
                        tooltip: l10n.settingsTitle,
                        onTap: () => _openSettings(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.homeGreeting,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: cs.primary,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.3,
                      fontSize: 12.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.homeWelcomeTitle,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: 25,
                      height: 1.25,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 18),
                  AppCard(
                    onTap: () => _openSearch(context),
                    radius: 18,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 15,
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search_rounded, color: cs.primary, size: 23),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.homeSearchHint,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: cs.onSurfaceVariant,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _ProgressCard(
                    percent: percent,
                    completed: stats.completedTopics,
                    total: stats.totalTopics,
                    onTap: () => _openProgress(context),
                  ),
                  const SizedBox(height: 6),
                  SectionHeader(
                    title: l10n.homeQuickActions,
                    padding: const EdgeInsets.fromLTRB(2, 22, 2, 10),
                  ),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: QuickActionTile(
                            icon: Icons.quiz_rounded,
                            color: AppConstants.sky,
                            title: l10n.homeQuizTitle,
                            subtitle: l10n.homeQuizSubtitle,
                            onTap: onOpenQuiz,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: QuickActionTile(
                            icon: Icons.emergency_share_rounded,
                            color: AppConstants.emergencyRed,
                            title: l10n.homeEmergencyTitle,
                            subtitle: l10n.homeEmergencySubtitle,
                            onTap: onOpenEmergency,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (tip != null) ...[
                    const SizedBox(height: 22),
                    _DailyTipCard(topicTip: tip, languageCode: lang),
                  ],
                  if (featured != null) ...[
                    SectionHeader(
                      title: l10n.homeFeatured,
                      padding: const EdgeInsets.fromLTRB(2, 24, 2, 10),
                    ),
                    _FeaturedTopicCard(
                      topic: featured,
                      languageCode: lang,
                      onTap: () => _openTopic(context, featured.id),
                    ),
                  ],
                  if (continueTopic != null) ...[
                    SectionHeader(
                      title: content.isContinuing
                          ? l10n.homeContinue
                          : l10n.homeStartHere,
                      padding: const EdgeInsets.fromLTRB(2, 24, 2, 10),
                    ),
                    TopicCard(
                      topic: continueTopic,
                      languageCode: lang,
                      bookmarked: content.isBookmarked(continueTopic.id),
                      completed: content.isCompleted(continueTopic.id),
                      onTap: () => _openTopic(context, continueTopic.id),
                    ),
                  ],
                  SectionHeader(
                    title: l10n.homeCategories,
                    actionLabel: l10n.viewAll,
                    onAction: onOpenLearn,
                    padding: const EdgeInsets.fromLTRB(2, 24, 0, 10),
                  ),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: content.categories.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          mainAxisExtent: 152,
                        ),
                    itemBuilder: (context, index) {
                      final category = content.categories[index];
                      return _HomeCategoryTile(
                        category: category,
                        content: content,
                        languageCode: lang,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                CategoryTopicsScreen(category: category),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 26),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.verified_user_rounded,
                        size: 15,
                        color: cs.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          l10n.settingsDataNote,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: cs.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                            fontSize: 11.5,
                          ),
                        ),
                      ),
                    ],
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

class _HeaderButton extends StatelessWidget {
  const _HeaderButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: cs.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(
            width: 42,
            height: 42,
            child: Icon(icon, size: 21, color: cs.primary),
          ),
        ),
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({
    required this.percent,
    required this.completed,
    required this.total,
    required this.onTap,
  });

  final double percent;
  final int completed;
  final int total;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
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
            color: AppConstants.navy.withValues(alpha: 0.24),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                SizedBox(
                  width: 66,
                  height: 66,
                  child: Stack(
                    fit: StackFit.expand,
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: percent,
                        strokeWidth: 7,
                        strokeCap: StrokeCap.round,
                        backgroundColor: Colors.white.withValues(alpha: 0.22),
                        color: Colors.white,
                      ),
                      Center(
                        child: Text(
                          l10n.progressPercentValue((percent * 100).round()),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.homeProgressTitle,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 15.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.homeProgressSubtitle(completed, total),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              l10n.viewProgress,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              color: Colors.white,
                              size: 14,
                            ),
                          ],
                        ),
                      ),
                    ],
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

class _DailyTipCard extends StatelessWidget {
  const _DailyTipCard({required this.topicTip, required this.languageCode});

  final SafetyTip topicTip;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    const amber = Color(0xFFE58A1F);
    return AppCard(
      padding: const EdgeInsets.all(16),
      borderColor: amber.withValues(alpha: isDark ? 0.35 : 0.25),
      color: Color.alphaBlend(
        amber.withValues(alpha: isDark ? 0.08 : 0.055),
        theme.cardTheme.color ?? cs.surface,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: amber.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.lightbulb_rounded,
                  color: amber,
                  size: 21,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.homeDailyTip,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: amber,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      topicTip.title(languageCode),
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 14.5,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            topicTip.description(languageCode),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: cs.onSurfaceVariant,
              fontSize: 13.5,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturedTopicCard extends StatelessWidget {
  const _FeaturedTopicCard({
    required this.topic,
    required this.languageCode,
    required this.onTap,
  });

  final Topic topic;
  final String languageCode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: cs.primaryContainer,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.star_rounded,
                      size: 14,
                      color: cs.onPrimaryContainer,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      l10n.homeFeaturedBadge,
                      style: TextStyle(
                        color: cs.onPrimaryContainer,
                        fontWeight: FontWeight.w800,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  topic.categoryName(languageCode),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: cs.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            topic.title(languageCode),
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: 19,
              height: 1.3,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            topic.introduction(languageCode),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: cs.onSurfaceVariant,
              height: 1.55,
              fontSize: 13.5,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(Icons.arrow_forward_rounded, size: 17, color: cs.primary),
              const SizedBox(width: 6),
              Text(
                l10n.topicOverview,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: cs.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.menu_book_rounded,
                size: 16,
                color: cs.onSurfaceVariant,
              ),
              const SizedBox(width: 5),
              Text(
                l10n.topicReadTime(4),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: cs.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HomeCategoryTile extends StatelessWidget {
  const _HomeCategoryTile({
    required this.category,
    required this.content,
    required this.languageCode,
    required this.onTap,
  });

  final Category category;
  final ContentProvider content;
  final String languageCode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final visual = categoryVisual(category.icon);
    final topics = content.topicsForCategory(category.id);
    final done = content.completedInCategory(category.id);
    final total = topics.length;
    final progress = total == 0 ? 0.0 : done / total;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(13),
      radius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CategoryIconBadge(iconKey: category.icon, size: 38, iconSize: 20),
              const Spacer(),
              if (total > 0 && done == total)
                const Icon(
                  Icons.check_circle_rounded,
                  color: AppConstants.success,
                  size: 18,
                )
              else
                Icon(
                  Icons.arrow_outward_rounded,
                  size: 16,
                  color: cs.onSurfaceVariant,
                ),
            ],
          ),
          const Spacer(),
          Text(
            category.name(languageCode),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: 13.5,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.topicsCount(total),
            style: theme.textTheme.labelSmall?.copyWith(
              color: cs.onSurfaceVariant,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 7),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              minHeight: 4,
              value: progress,
              color: visual.color,
              backgroundColor: visual.color.withValues(alpha: 0.16),
            ),
          ),
        ],
      ),
    );
  }
}
