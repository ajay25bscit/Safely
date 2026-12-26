import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../localization/generated/app_localizations.dart';
import '../providers/preferences_provider.dart';
import '../services/notification_service.dart';
import '../utils/constants.dart';
import '../utils/formatters.dart';
import 'policy_screen.dart';
import 'progress_screen.dart';

/// Language, appearance, reminder, progress and legal information.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _version = AppConstants.fallbackVersion;
  bool _notificationBusy = false;

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final version = await Formatters.appVersion();
    if (!mounted) return;
    setState(() => _version = version);
  }

  Future<void> _changeLanguage(String code) async {
    final prefs = context.read<PreferencesProvider>();
    if (prefs.languageCode == code) return;
    await prefs.setLanguage(code);
    if (prefs.notificationsEnabled) {
      await NotificationService.instance.setDailyReminder(
        enabled: true,
        languageCode: code,
      );
    }
  }

  Future<void> _toggleNotifications(bool value) async {
    if (_notificationBusy) return;
    setState(() => _notificationBusy = true);
    final prefs = context.read<PreferencesProvider>();
    try {
      if (value) {
        final scheduled = await NotificationService.instance.setDailyReminder(
          enabled: true,
          languageCode: prefs.languageCode,
        );
        if (!mounted) return;
        if (scheduled) {
          await prefs.setNotificationsEnabled(true);
          if (!mounted) return;
          _showMessage(AppLocalizations.of(context).settingsNotificationsOn);
        } else {
          await prefs.setNotificationsEnabled(false);
          if (!mounted) return;
          _showMessage(
            AppLocalizations.of(context).settingsNotificationsDenied,
          );
        }
      } else {
        await NotificationService.instance.setDailyReminder(
          enabled: false,
          languageCode: prefs.languageCode,
        );
        if (!mounted) return;
        await prefs.setNotificationsEnabled(false);
        if (!mounted) return;
        _showMessage(AppLocalizations.of(context).settingsNotificationsOff);
      }
    } finally {
      if (mounted) setState(() => _notificationBusy = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _openPolicy(PolicyType type) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => PolicyScreen(type: type)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = context.watch<PreferencesProvider>();
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 36),
          children: [
            _SectionLabel(l10n.settingsLanguage),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SettingHeading(
                      icon: Icons.translate_rounded,
                      title: l10n.settingsLanguage,
                      subtitle: l10n.settingsLanguageSubtitle,
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<String>(
                        segments: [
                          ButtonSegment<String>(
                            value: AppConstants.langEnglish,
                            label: Text(l10n.settingsEnglish),
                            icon: const Text(
                              'A',
                              style: TextStyle(fontWeight: FontWeight.w800),
                            ),
                          ),
                          ButtonSegment<String>(
                            value: AppConstants.langTamil,
                            label: Text(l10n.settingsTamil),
                            icon: const Text(
                              'த',
                              style: TextStyle(fontWeight: FontWeight.w800),
                            ),
                          ),
                        ],
                        selected: {prefs.languageCode},
                        showSelectedIcon: false,
                        onSelectionChanged: (selection) {
                          _changeLanguage(selection.first);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            _SectionLabel(l10n.settingsAppearance),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SettingHeading(
                      icon: Icons.palette_rounded,
                      title: l10n.settingsAppearance,
                      subtitle: l10n.settingsAppearanceSubtitle,
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _ThemeChoice(
                          label: l10n.settingsThemeSystem,
                          icon: Icons.brightness_auto_rounded,
                          selected: prefs.themeMode == ThemeMode.system,
                          onTap: () => prefs.setThemeMode(ThemeMode.system),
                        ),
                        _ThemeChoice(
                          label: l10n.settingsThemeLight,
                          icon: Icons.light_mode_rounded,
                          selected: prefs.themeMode == ThemeMode.light,
                          onTap: () => prefs.setThemeMode(ThemeMode.light),
                        ),
                        _ThemeChoice(
                          label: l10n.settingsThemeDark,
                          icon: Icons.dark_mode_rounded,
                          selected: prefs.themeMode == ThemeMode.dark,
                          onTap: () => prefs.setThemeMode(ThemeMode.dark),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            _SectionLabel(l10n.settingsNotifications),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    value: prefs.notificationsEnabled,
                    onChanged: _notificationBusy ? null : _toggleNotifications,
                    contentPadding: const EdgeInsets.fromLTRB(16, 8, 12, 8),
                    secondary: _IconBox(
                      icon: Icons.notifications_active_rounded,
                    ),
                    title: Text(
                      l10n.settingsNotifications,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(l10n.settingsNotificationsSubtitle),
                    ),
                  ),
                  const Divider(indent: 70),
                  ListTile(
                    contentPadding: const EdgeInsets.fromLTRB(16, 4, 12, 4),
                    leading: _IconBox(icon: Icons.insights_rounded),
                    title: Text(
                      l10n.settingsLearningProgress,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(l10n.settingsLearningProgressSubtitle),
                    ),
                    trailing: Icon(
                      Icons.chevron_right_rounded,
                      color: cs.onSurfaceVariant,
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ProgressScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            _SectionLabel(l10n.settingsLegal),
            Card(
              child: Column(
                children: [
                  _LegalTile(
                    icon: Icons.info_rounded,
                    title: l10n.settingsAbout,
                    onTap: () => _openPolicy(PolicyType.about),
                  ),
                  const Divider(indent: 68),
                  _LegalTile(
                    icon: Icons.privacy_tip_rounded,
                    title: l10n.settingsPrivacy,
                    onTap: () => _openPolicy(PolicyType.privacy),
                  ),
                  const Divider(indent: 68),
                  _LegalTile(
                    icon: Icons.gavel_rounded,
                    title: l10n.settingsDisclaimer,
                    onTap: () => _openPolicy(PolicyType.disclaimer),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 26),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.verified_user_rounded,
                      size: 16,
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
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.settingsVersion(_version),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: cs.onSurfaceVariant.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 6, 4, 10),
      child: Text(
        text,
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w800,
          fontSize: 13,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class _IconBox extends StatelessWidget {
  const _IconBox({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: cs.primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: cs.primary, size: 21),
    );
  }
}

class _SettingHeading extends StatelessWidget {
  const _SettingHeading({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _IconBox(icon: icon),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ThemeChoice extends StatelessWidget {
  const _ThemeChoice({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ChoiceChip(
      selected: selected,
      onSelected: (_) => onTap(),
      avatar: Icon(
        icon,
        size: 17,
        color: selected ? cs.primary : cs.onSurfaceVariant,
      ),
      label: Text(label),
      showCheckmark: false,
      selectedColor: cs.primaryContainer,
      backgroundColor: cs.surface,
      side: BorderSide(color: selected ? cs.primary : cs.outlineVariant),
      labelStyle: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 13,
        color: selected ? cs.onPrimaryContainer : cs.onSurface,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
    );
  }
}

class _LegalTile extends StatelessWidget {
  const _LegalTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      contentPadding: const EdgeInsets.fromLTRB(16, 4, 12, 4),
      leading: _IconBox(icon: icon),
      title: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w700,
          fontSize: 15,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: theme.colorScheme.onSurfaceVariant,
      ),
      onTap: onTap,
    );
  }
}
