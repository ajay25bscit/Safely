import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../localization/generated/app_localizations.dart';
import '../models/topic.dart';
import '../providers/content_provider.dart';
import '../providers/preferences_provider.dart';
import '../widgets/common_widgets.dart';
import 'topic_detail_screen.dart';

/// Offline search across English/Tamil titles, categories and keywords.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  Timer? _debounce;
  String _query = '';
  List<Topic> _results = const [];
  bool _searching = false;
  bool _hasError = false;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    final query = value.trim();
    setState(() {
      _query = query;
      _hasError = false;
      if (query.isEmpty) {
        _results = const [];
        _searching = false;
      } else {
        _searching = true;
      }
    });
    if (query.isEmpty) return;
    _debounce = Timer(const Duration(milliseconds: 260), () {
      _runSearch(query);
    });
  }

  Future<void> _runSearch(String query) async {
    if (query.isEmpty) return;
    try {
      final results = await context.read<ContentProvider>().searchTopics(query);
      if (!mounted || query != _query) return;
      setState(() {
        _results = results;
        _searching = false;
        _hasError = false;
      });
    } catch (_) {
      if (!mounted || query != _query) return;
      setState(() {
        _results = const [];
        _searching = false;
        _hasError = true;
      });
    }
  }

  void _clear() {
    _debounce?.cancel();
    _controller.clear();
    setState(() {
      _query = '';
      _results = const [];
      _searching = false;
      _hasError = false;
    });
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final content = context.watch<ContentProvider>();
    final lang = context.watch<PreferencesProvider>().languageCode;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.searchTitle)),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                autofocus: true,
                textInputAction: TextInputAction.search,
                onChanged: _onChanged,
                onSubmitted: (value) {
                  _debounce?.cancel();
                  final query = value.trim();
                  setState(() {
                    _query = query;
                    _searching = query.isNotEmpty;
                  });
                  _runSearch(query);
                },
                decoration: InputDecoration(
                  hintText: l10n.searchHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          tooltip: l10n.searchClear,
                          onPressed: _clear,
                          icon: const Icon(Icons.close_rounded),
                        )
                      : null,
                ),
              ),
            ),
            Expanded(
              child: Builder(
                builder: (context) {
                  if (_query.isEmpty) {
                    return EmptyState(
                      icon: Icons.manage_search_rounded,
                      title: l10n.searchPrompt,
                      body: l10n.learnSubtitle,
                      actionLabel: l10n.searchBrowse,
                      onAction: () => Navigator.of(context).pop(),
                    );
                  }
                  if (_searching) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (_hasError) {
                    return EmptyState(
                      icon: Icons.error_outline_rounded,
                      title: l10n.errorTitle,
                      body: l10n.errorBody,
                      actionLabel: l10n.retry,
                      onAction: () => _runSearch(_query),
                    );
                  }
                  if (_results.isEmpty) {
                    return EmptyState(
                      icon: Icons.search_off_rounded,
                      title: l10n.searchNoResults,
                      body: l10n.searchNoResultsBody,
                    );
                  }
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          l10n.searchResults(_results.length),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      for (final topic in _results) ...[
                        TopicCard(
                          topic: topic,
                          languageCode: lang,
                          bookmarked: content.isBookmarked(topic.id),
                          completed: content.isCompleted(topic.id),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  TopicDetailScreen(topicId: topic.id),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
