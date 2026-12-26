import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../localization/generated/app_localizations.dart';
import '../models/category.dart';
import '../providers/content_provider.dart';
import '../providers/preferences_provider.dart';
import '../utils/constants.dart';
import '../widgets/common_widgets.dart';
import 'topic_detail_screen.dart';

/// Lists all topics inside one safety category.
class CategoryTopicsScreen extends StatelessWidget {
  const CategoryTopicsScreen({super.key, required this.category});

  final Category category;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final lang = context.watch<PreferencesProvider>().languageCode;
    final content = context.watch<ContentProvider>();
    final topics = content.topicsForCategory(category.id);
    final completed = content.completedInCategory(category.id);
    final accent = categoryVisual(category.icon).color;
    final isDark = theme.brightness == Brightness.dark;
    final progress = topics.isEmpty ? 0.0 : completed / topics.length;

    return Scaffold(
      appBar: AppBar(title: Text(category.name(lang))),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    accent.withValues(alpha: isDark ? 0.28 : 0.16),
                    accent.withValues(alpha: isDark ? 0.08 : 0.04),
                  ],
                ),
                border: Border.all(
                  color: accent.withValues(alpha: isDark ? 0.35 : 0.18),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CategoryIconBadge(
                        iconKey: category.icon,
                        size: 58,
                        iconSize: 30,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          category.description(lang),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.5,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: cs.onSurface.withValues(alpha: 0.86),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text(
                        l10n.topicsCount(topics.length),
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        l10n.progressCompletedCount(completed, topics.length),
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: completed == topics.length && topics.isNotEmpty
                              ? AppConstants.success
                              : cs.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(9),
                    child: LinearProgressIndicator(
                      minHeight: 7,
                      value: progress,
                      color: accent,
                      backgroundColor: accent.withValues(alpha: 0.16),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            if (topics.isEmpty)
              EmptyState(
                icon: Icons.menu_book_rounded,
                title: l10n.searchNoResults,
                body: l10n.searchNoResultsBody,
              )
            else
              for (final topic in topics) ...[
                TopicCard(
                  topic: topic,
                  languageCode: lang,
                  bookmarked: content.isBookmarked(topic.id),
                  completed: content.isCompleted(topic.id),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => TopicDetailScreen(topicId: topic.id),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
          ],
        ),
      ),
    );
  }
}
