import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Schedules a local, offline daily safety reminder at 9:00 AM.
class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  static const int _dailyTipId = 1001;
  static const String _channelId = 'safely_daily_tips';
  static const String _channelName = 'Daily safety tips';
  static const String _channelDescription =
      'A short daily reminder to open SAFELY and read a safety tip.';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<bool> _ensureInitialized() async {
    if (!_supported) return false;
    if (_initialized) return true;
    try {
      tz_data.initializeTimeZones();
      try {
        final info = await FlutterTimezone.getLocalTimezone();
        tz.setLocalLocation(tz.getLocation(info.identifier));
      } catch (_) {
        // India-only fallback if the platform timezone lookup is unavailable.
        tz.setLocalLocation(tz.getLocation('Asia/Kolkata'));
      }
      const settings = InitializationSettings(
        android: AndroidInitializationSettings('@drawable/ic_notification'),
      );
      await _plugin.initialize(settings: settings);
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      await android?.createNotificationChannel(
        const AndroidNotificationChannel(
          _channelId,
          _channelName,
          description: _channelDescription,
          importance: Importance.defaultImportance,
        ),
      );
      _initialized = true;
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Requests notification permission on Android 13+.
  Future<bool> requestPermission() async {
    if (!await _ensureInitialized()) return false;
    try {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      final granted = await android?.requestNotificationsPermission();
      return granted ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Enables or cancels the daily reminder. Returns whether the state was saved.
  Future<bool> setDailyReminder({
    required bool enabled,
    required String languageCode,
  }) async {
    if (!await _ensureInitialized()) return false;
    try {
      await _plugin.cancel(id: _dailyTipId);
      if (!enabled) return true;

      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      final granted = await android?.requestNotificationsPermission();
      if (granted == false) return false;

      final now = tz.TZDateTime.now(tz.local);
      var scheduled = tz.TZDateTime(tz.local, now.year, now.month, now.day, 9);
      if (!scheduled.isAfter(now)) {
        scheduled = scheduled.add(const Duration(days: 1));
      }
      final isTamil = languageCode == 'ta';
      final title = isTamil
          ? 'SAFELY இன்றைய பாதுகாப்பு குறிப்பு'
          : 'SAFELY daily safety tip';
      final body = isTamil
          ? 'இன்றைய பாதுகாப்பு குறிப்பைப் படிக்க SAFELY செயலியைத் திறக்கவும்.'
          : 'Open SAFELY to read today’s safety tip and know your rights.';

      await _plugin.zonedSchedule(
        id: _dailyTipId,
        title: title,
        body: body,
        scheduledDate: scheduled,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            _channelId,
            _channelName,
            channelDescription: _channelDescription,
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> cancelDailyReminder() async {
    if (!await _ensureInitialized()) return;
    try {
      await _plugin.cancel(id: _dailyTipId);
    } catch (_) {
      // A failed cancellation is harmless; the user can toggle again.
    }
  }
}
