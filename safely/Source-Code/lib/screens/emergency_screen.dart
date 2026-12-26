import 'package:flutter/material.dart';

import '../localization/generated/app_localizations.dart';
import '../services/launcher_service.dart';
import '../utils/constants.dart';
import '../widgets/common_widgets.dart';
import 'settings_screen.dart';

class _Helpline {
  const _Helpline({
    required this.number,
    required this.name,
    required this.purpose,
    required this.icon,
    required this.color,
    this.primary = false,
  });

  final String number;
  final String name;
  final String purpose;
  final IconData icon;
  final Color color;
  final bool primary;
}

/// Official Indian emergency and support helplines with explicit call actions.
class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  Future<void> _confirmAndCall(BuildContext context, _Helpline line) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(Icons.phone_in_talk_rounded, color: line.color, size: 30),
        title: Text(l10n.emergencyCallTitle(line.number)),
        content: Text(l10n.emergencyCallBody(line.name, line.number)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: line.color),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            icon: const Icon(Icons.call_rounded, size: 18),
            label: Text(l10n.emergencyCallConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final launched = await LauncherService.callNumber(line.number);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.emergencyNumberNotFound)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final primary = _Helpline(
      number: AppConstants.phoneErss,
      name: l10n.helpline112Name,
      purpose: l10n.helpline112Purpose,
      icon: Icons.emergency_rounded,
      color: AppConstants.emergencyRed,
      primary: true,
    );
    final core = <_Helpline>[
      _Helpline(
        number: AppConstants.phoneWomen,
        name: l10n.helpline181Name,
        purpose: l10n.helpline181Purpose,
        icon: Icons.female_rounded,
        color: const Color(0xFFD81B60),
      ),
      _Helpline(
        number: AppConstants.phoneChild,
        name: l10n.helpline1098Name,
        purpose: l10n.helpline1098Purpose,
        icon: Icons.child_care_rounded,
        color: const Color(0xFFF57C00),
      ),
      _Helpline(
        number: AppConstants.phoneCyber,
        name: l10n.helpline1930Name,
        purpose: l10n.helpline1930Purpose,
        icon: Icons.shield_rounded,
        color: const Color(0xFF3949AB),
      ),
    ];
    final others = <_Helpline>[
      _Helpline(
        number: AppConstants.phoneLegalAid,
        name: l10n.helpline15100Name,
        purpose: l10n.helpline15100Purpose,
        icon: Icons.gavel_rounded,
        color: const Color(0xFF00897B),
      ),
      _Helpline(
        number: AppConstants.phoneElderLine,
        name: l10n.helpline14567Name,
        purpose: l10n.helpline14567Purpose,
        icon: Icons.elderly_rounded,
        color: const Color(0xFF7E57C2),
      ),
      _Helpline(
        number: '1915',
        name: l10n.helpline1915Name,
        purpose: l10n.helpline1915Purpose,
        icon: Icons.shopping_bag_rounded,
        color: const Color(0xFFB7791F),
      ),
      _Helpline(
        number: '14416',
        name: l10n.helpline14416Name,
        purpose: l10n.helpline14416Purpose,
        icon: Icons.favorite_rounded,
        color: const Color(0xFF1B9C6B),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.emergencyTitle),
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
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 36),
          children: [
            Text(
              l10n.emergencyIntro,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: cs.onSurfaceVariant,
                height: 1.5,
                fontSize: 14.5,
              ),
            ),
            const SizedBox(height: 14),
            SoftBanner(
              icon: Icons.warning_amber_rounded,
              color: AppConstants.emergencyRed,
              child: Text(
                l10n.emergencyDisclaimer,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                  color: cs.onSurface,
                ),
              ),
            ),
            const SizedBox(height: 18),
            _PrimaryHelplineCard(
              line: primary,
              onCall: () => _confirmAndCall(context, primary),
            ),
            for (final line in core) ...[
              const SizedBox(height: 12),
              _HelplineCard(
                line: line,
                onCall: () => _confirmAndCall(context, line),
              ),
            ],
            SectionHeader(
              title: l10n.emergencyCategoryTitle,
              padding: const EdgeInsets.fromLTRB(2, 26, 2, 10),
            ),
            for (var i = 0; i < others.length; i++) ...[
              if (i > 0) const SizedBox(height: 12),
              _HelplineCard(
                line: others[i],
                onCall: () => _confirmAndCall(context, others[i]),
              ),
            ],
            SectionHeader(
              title: l10n.emergencyQuickTipTitle,
              padding: const EdgeInsets.fromLTRB(2, 26, 2, 10),
            ),
            AppCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _TipRow(index: 1, text: l10n.emergencyQuickTip1),
                  const SizedBox(height: 12),
                  _TipRow(index: 2, text: l10n.emergencyQuickTip2),
                  const SizedBox(height: 12),
                  _TipRow(index: 3, text: l10n.emergencyQuickTip3),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.verified_user_rounded,
                  size: 16,
                  color: cs.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.emergencyNote,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: cs.onSurfaceVariant,
                      height: 1.45,
                    ),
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

class _PrimaryHelplineCard extends StatelessWidget {
  const _PrimaryHelplineCard({required this.line, required this.onCall});

  final _Helpline line;
  final VoidCallback onCall;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE05252), Color(0xFFD64545), Color(0xFFB3261E)],
        ),
        boxShadow: [
          BoxShadow(
            color: AppConstants.emergencyRed.withValues(alpha: 0.28),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.20),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(line.icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  line.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                    height: 1.25,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.20),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(
                  l10n.emergencyAvailable,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            line.number,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 46,
              height: 1,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            line.purpose,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.5,
              height: 1.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFFB3261E),
              ),
              onPressed: onCall,
              icon: const Icon(Icons.phone_in_talk_rounded),
              label: Text(l10n.callNow),
            ),
          ),
        ],
      ),
    );
  }
}

class _HelplineCard extends StatelessWidget {
  const _HelplineCard({required this.line, required this.onCall});

  final _Helpline line;
  final VoidCallback onCall;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final tint = isDark
        ? Color.lerp(line.color, Colors.white, 0.35)!
        : line.color;

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              color: line.color.withValues(alpha: isDark ? 0.22 : 0.11),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(line.icon, size: 19, color: tint),
                const SizedBox(height: 2),
                Text(
                  line.number,
                  style: TextStyle(
                    color: tint,
                    fontWeight: FontWeight.w800,
                    fontSize: line.number.length > 4 ? 14 : 16,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  line.name,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  line.purpose,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: cs.onSurfaceVariant,
                    height: 1.45,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 11),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 42),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      foregroundColor: tint,
                      side: BorderSide(
                        color: line.color.withValues(
                          alpha: isDark ? 0.55 : 0.40,
                        ),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                      textStyle: const TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontFamilyFallback: ['NotoSansTamil'],
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                    onPressed: onCall,
                    icon: const Icon(Icons.call_rounded, size: 17),
                    label: Text(l10n.callNow),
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

class _TipRow extends StatelessWidget {
  const _TipRow({required this.index, required this.text});

  final int index;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 26,
          height: 26,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.11),
            shape: BoxShape.circle,
          ),
          child: Text(
            '$index',
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w800,
              fontSize: 12.5,
            ),
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              text,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.45,
                fontSize: 13.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
