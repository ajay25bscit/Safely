import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../localization/generated/app_localizations.dart';
import '../providers/content_provider.dart';
import '../providers/preferences_provider.dart';
import '../utils/constants.dart';
import '../widgets/shield_logo.dart';
import 'main_shell.dart';
import 'onboarding_screen.dart';

/// Branded launch screen. Opens the offline database and then routes onward.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _bootstrap();
    });
  }

  Future<void> _bootstrap() async {
    final content = context.read<ContentProvider>();
    final prefs = context.read<PreferencesProvider>();
    await Future.wait<void>([
      content.load(),
      Future<void>.delayed(const Duration(milliseconds: 1650)),
    ]);
    if (!mounted) return;
    final next = prefs.onboardingComplete
        ? const MainShell()
        : const OnboardingScreen();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 460),
        pageBuilder: (_, _, _) => next,
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppConstants.navyDeep,
              AppConstants.navy,
              Color(0xFF1A67A8),
            ],
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -70,
              right: -60,
              child: _GlowCircle(size: 220, alpha: 0.07),
            ),
            Positioned(
              bottom: -90,
              left: -80,
              child: _GlowCircle(size: 260, alpha: 0.06),
            ),
            SafeArea(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 168,
                      height: 168,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.08),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.16),
                          width: 1.4,
                        ),
                      ),
                      child: const ShieldLogo(size: 118),
                    ),
                    const SizedBox(height: 26),
                    Text.rich(
                      const TextSpan(
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          fontSize: 38,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 3.2,
                          height: 1,
                        ),
                        children: [
                          TextSpan(
                            text: 'SAFE',
                            style: TextStyle(color: Colors.white),
                          ),
                          TextSpan(
                            text: 'LY',
                            style: TextStyle(color: AppConstants.skyLight),
                          ),
                        ],
                      ),
                      semanticsLabel: AppConstants.appName,
                    ),
                    const SizedBox(height: 14),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 34),
                      child: Text(
                        l10n.appTagline,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14.5,
                          height: 1.5,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 44),
                    const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: Colors.white70,
                        backgroundColor: Colors.white24,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.loading,
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlowCircle extends StatelessWidget {
  const _GlowCircle({required this.size, required this.alpha});

  final double size;
  final double alpha;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: alpha),
      ),
    );
  }
}
