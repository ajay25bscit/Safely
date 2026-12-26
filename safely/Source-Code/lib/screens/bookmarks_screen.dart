import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../localization/generated/app_localizations.dart';
import '../providers/content_provider.dart';
import '../providers/preferences_provider.dart';
import '../widgets/common_widgets.dart';
import 'settings_screen.dart';
import 'topic_detail_screen.dart';

/// Bookmarked topics for quick offline revision.
class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key, required this.onBrowse});

  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final content = context.watch<ContentProvider>();
    final lang = context.watch<PreferencesProvider>().languageCode;
    final saved = content.bookmarkedTopics;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.savedTitle),
        actions: [
          IconButton(
            tooltip: l10n.settingsTitle,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
            ),
            icon: const Icon(Icons.settings_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Builder(
          builder: (context) {
            if (content.isLoading && !content.hasLoaded) {
              return const Center(child: CircularProgressIndicator());
            }
            if (saved.isEmpty) {
              return EmptyState(
                icon: Icons.bookmark_border_rounded,
                title: l10n.savedEmpty,
                body: l10n.savedEmptyBody,
                actionLabel: l10n.savedBrowse,
                onAction: onBrowse,
              );
            }
            return RefreshIndicator(
              onRefresh: content.load,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                      l10n.savedSubtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        height: 1.5,
                      ),
                    ),
                  ),
                  for (final topic in saved) ...[
                    TopicCard(
                      topic: topic,
                      languageCode: lang,
                      bookmarked: true,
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
            );
          },
        ),
      ),
    );
  }
}
