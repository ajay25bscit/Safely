import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../localization/generated/app_localizations.dart';
import '../models/topic.dart';
import '../providers/content_provider.dart';
import '../providers/preferences_provider.dart';
import '../providers/quiz_provider.dart';
import '../utils/constants.dart';
import '../utils/formatters.dart';
import '../widgets/common_widgets.dart';
import 'quiz_screen.dart';

/// Full bilingual guide for one safety-rights topic.
class TopicDetailScreen extends StatefulWidget {
  const TopicDetailScreen({super.key, required this.topicId});

  final int topicId;

  @override
  State<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final content = context.read<ContentProvider>();
      if (content.topicById(widget.topicId) != null) {
        content.markTopicStarted(widget.topicId);
      }
    });
  }

  int _readingMinutes(Topic topic, String lang) {
    final chars = [
      topic.title(lang),
      topic.introduction(lang),
      topic.meaning(lang),
      topic.rights(lang),
      topic.example(lang),
      topic.actions(lang),
      topic.nextSteps(lang),
      topic.precautions(lang),
    ].fold<int>(0, (sum, value) => sum + value.length);
    return (chars / 1150).ceil().clamp(2, 14).toInt();
  }

  void _openQuiz(BuildContext context, int categoryId) {
    final content = context.read<ContentProvider>();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChangeNotifierProvider<QuizProvider>(
          create: (_) => QuizProvider(content.database, content),
          child: QuizScreen(initialCategoryId: categoryId),
        ),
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
    final topic = content.topicById(widget.topicId);

    if (topic == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.learnTitle)),
        body: content.isLoading
            ? const Center(child: CircularProgressIndicator())
            : EmptyState(
                icon: Icons.menu_book_rounded,
                title: l10n.topicNotFound,
                body: l10n.errorBody,
              ),
      );
    }

    final completed = content.isCompleted(topic.id);
    final bookmarked = content.isBookmarked(topic.id);
    final category = content.categoryById(topic.categoryId);
    final categoryIcon = category?.icon ?? 'personal';
    final visualColor = categoryVisual(categoryIcon).color;
    final isDark = theme.brightness == Brightness.dark;
    final reviewed = Formatters.readableDate(topic.lastReviewed, lang);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          topic.categoryName(lang),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            fontSize: 16,
          ),
        ),
        actions: [
          IconButton(
            tooltip: bookmarked ? l10n.topicBookmarked : l10n.topicBookmark,
            onPressed: () => content.toggleBookmark(topic.id),
            icon: Icon(
              bookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: bookmarked ? cs.primary : null,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
          child: completed
              ? OutlinedButton.icon(
                  onPressed: () => content.setTopicCompleted(topic.id, false),
                  icon: const Icon(Icons.check_circle_rounded, size: 19),
                  label: Text(l10n.topicMarkIncomplete),
                )
              : FilledButton.icon(
                  onPressed: () => content.setTopicCompleted(topic.id, true),
                  icon: const Icon(Icons.task_alt_rounded, size: 19),
                  label: Text(l10n.topicMarkComplete),
                ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 6, 20, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    visualColor.withValues(alpha: isDark ? 0.26 : 0.15),
                    visualColor.withValues(alpha: isDark ? 0.07 : 0.035),
                  ],
                ),
                border: Border.all(
                  color: visualColor.withValues(alpha: isDark ? 0.34 : 0.18),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CategoryIconBadge(
                        iconKey: categoryIcon,
                        size: 42,
                        iconSize: 22,
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Text(
                          topic.categoryName(lang),
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: isDark
                                ? Color.lerp(visualColor, Colors.white, 0.35)
                                : visualColor,
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      if (completed)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppConstants.success.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.check_circle_rounded,
                                size: 14,
                                color: AppConstants.success,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                l10n.topicCompleted,
                                style: const TextStyle(
                                  color: AppConstants.success,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    topic.title(lang),
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: 23,
                      height: 1.3,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    topic.introduction(lang),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: cs.onSurface.withValues(alpha: 0.86),
                      height: 1.6,
                      fontSize: 14.2,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _MetaItem(
                        icon: Icons.schedule_rounded,
                        label: l10n.topicReadTime(_readingMinutes(topic, lang)),
                      ),
                      const SizedBox(height: 6),
                      _MetaItem(
                        icon: Icons.verified_rounded,
                        label: l10n.topicLastReviewed(reviewed),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 44),
                      foregroundColor: bookmarked ? cs.primary : cs.onSurface,
                      side: BorderSide(
                        color: bookmarked ? cs.primary : cs.outline,
                      ),
                    ),
                    onPressed: () => content.toggleBookmark(topic.id),
                    icon: Icon(
                      bookmarked
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      size: 18,
                    ),
                    label: Text(
                      bookmarked ? l10n.topicBookmarked : l10n.topicBookmark,
                    ),
                  ),
                ],
              ),
            ),
            if (completed) ...[
              const SizedBox(height: 14),
              SoftBanner(
                icon: Icons.task_alt_rounded,
                color: AppConstants.success,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text(
                    l10n.topicCompletedBanner,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 14),
            _SectionCard(
              icon: Icons.lightbulb_outline_rounded,
              title: l10n.topicMeaning,
              body: topic.meaning(lang),
            ),
            const SizedBox(height: 12),
            _SectionCard(
              icon: Icons.verified_user_rounded,
              title: l10n.topicRights,
              body: topic.rights(lang),
              bulleted: true,
            ),
            const SizedBox(height: 12),
            _SectionCard(
              icon: Icons.auto_stories_rounded,
              title: l10n.topicExample,
              body: topic.example(lang),
            ),
            const SizedBox(height: 12),
            _SectionCard(
              icon: Icons.checklist_rounded,
              title: l10n.topicActions,
              body: topic.actions(lang),
              bulleted: true,
              accent: AppConstants.success,
            ),
            const SizedBox(height: 12),
            _SectionCard(
              icon: Icons.account_tree_rounded,
              title: l10n.topicNextSteps,
              body: topic.nextSteps(lang),
              bulleted: true,
            ),
            const SizedBox(height: 12),
            _SectionCard(
              icon: Icons.health_and_safety_rounded,
              title: l10n.topicPrecautions,
              body: topic.precautions(lang),
              bulleted: true,
              accent: AppConstants.warning,
            ),
            const SizedBox(height: 12),
            _SectionCard(
              icon: Icons.link_rounded,
              title: l10n.topicSources,
              body: topic.sourceReference,
              sources: true,
            ),
            const SizedBox(height: 16),
            AppCard(
              padding: const EdgeInsets.all(18),
              borderColor: cs.primary.withValues(alpha: 0.25),
              color: Color.alphaBlend(
                cs.primary.withValues(alpha: isDark ? 0.10 : 0.055),
                theme.cardTheme.color ?? cs.surface,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: cs.primary.withValues(alpha: 0.13),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Icon(
                          Icons.quiz_rounded,
                          color: cs.primary,
                          size: 23,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.topicQuizCta,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              l10n.topicQuizCtaBody,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: cs.onSurfaceVariant,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => _openQuiz(context, topic.categoryId),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: Text(l10n.startQuiz),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SoftBanner(
              icon: Icons.info_outline_rounded,
              color: AppConstants.sky,
              child: Text(
                l10n.topicDisclaimer,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: cs.onSurfaceVariant,
                  height: 1.55,
                  fontSize: 12.2,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Center(
              child: Text(
                l10n.topicLastReviewed(reviewed),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: cs.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  const _MetaItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;
    return Row(
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 11.5,
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.icon,
    required this.title,
    required this.body,
    this.bulleted = false,
    this.sources = false,
    this.accent,
  });

  final IconData icon;
  final String title;
  final String body;
  final bool bulleted;
  final bool sources;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final color = accent ?? cs.primary;
    final lines = body
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList(growable: false);

    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, size: 18, color: color),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 15.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (bulleted)
            Column(
              children: [
                for (var i = 0; i < lines.length; i++) ...[
                  if (i > 0) const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        margin: const EdgeInsets.only(top: 7),
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          lines[i],
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.55,
                            fontSize: 13.7,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            )
          else if (sources)
            Column(
              children: [
                for (var i = 0; i < lines.length; i++) ...[
                  if (i > 0) const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(
                          Icons.public_rounded,
                          size: 16,
                          color: cs.secondary,
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: SelectableText(
                          lines[i],
                          style: theme.textTheme.bodySmall?.copyWith(
                            height: 1.5,
                            fontSize: 12.5,
                            color: cs.onSurfaceVariant,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            )
          else
            Text(
              body,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.6,
                fontSize: 13.8,
                color: cs.onSurface.withValues(alpha: 0.88),
              ),
            ),
        ],
      ),
    );
  }
}
