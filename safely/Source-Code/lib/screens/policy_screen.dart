import 'package:flutter/material.dart';

import '../localization/generated/app_localizations.dart';
import '../widgets/shield_logo.dart';

enum PolicyType { about, privacy, disclaimer }

/// Full-screen reader for About, Privacy Policy and Disclaimer.
class PolicyScreen extends StatelessWidget {
  const PolicyScreen({super.key, required this.type});

  final PolicyType type;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final title = switch (type) {
      PolicyType.about => l10n.aboutTitle,
      PolicyType.privacy => l10n.privacyTitle,
      PolicyType.disclaimer => l10n.disclaimerTitle,
    };
    final body = switch (type) {
      PolicyType.about => l10n.aboutBody,
      PolicyType.privacy => l10n.privacyBody,
      PolicyType.disclaimer => l10n.disclaimerBody,
    };
    final icon = switch (type) {
      PolicyType.about => Icons.info_rounded,
      PolicyType.privacy => Icons.lock_rounded,
      PolicyType.disclaimer => Icons.gavel_rounded,
    };

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            if (type == PolicyType.about)
              const Padding(
                padding: EdgeInsets.only(bottom: 20),
                child: Center(child: SafelyWordmark(fontSize: 30)),
              )
            else
              Container(
                width: 58,
                height: 58,
                margin: const EdgeInsets.only(bottom: 18),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(icon, color: theme.colorScheme.primary, size: 28),
              ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  body,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    height: 1.7,
                    fontSize: 15,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.9),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
