import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'database/database_helper.dart';
import 'localization/generated/app_localizations.dart';
import 'providers/content_provider.dart';
import 'providers/preferences_provider.dart';
import 'providers/quiz_provider.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'utils/constants.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPreferences = await SharedPreferences.getInstance();
  final preferences = PreferencesProvider(sharedPreferences);
  final content = ContentProvider(DatabaseHelper.instance);
  runApp(SafelyApp(preferences: preferences, content: content));
}

/// Root widget wiring state providers, themes and English/Tamil localization.
class SafelyApp extends StatelessWidget {
  const SafelyApp({
    super.key,
    required this.preferences,
    required this.content,
  });

  final PreferencesProvider preferences;
  final ContentProvider content;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<PreferencesProvider>.value(value: preferences),
        ChangeNotifierProvider<ContentProvider>.value(value: content),
        ChangeNotifierProvider<QuizProvider>(
          create: (_) => QuizProvider(content.database, content),
        ),
      ],
      child: Consumer<PreferencesProvider>(
        builder: (context, prefs, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (context) => AppLocalizations.of(context).appName,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: prefs.themeMode,
            locale: prefs.locale,
            supportedLocales: AppConstants.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
