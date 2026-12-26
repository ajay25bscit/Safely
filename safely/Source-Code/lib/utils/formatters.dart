import 'package:package_info_plus/package_info_plus.dart';

/// Formats dates and app version strings without requiring network access.
class Formatters {
  Formatters._();

  static const List<String> _monthsEn = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static const List<String> _monthsTa = [
    'ஜனவரி',
    'பிப்ரவரி',
    'மார்ச்',
    'ஏப்ரல்',
    'மே',
    'ஜூன்',
    'ஜூலை',
    'ஆகஸ்ட்',
    'செப்டம்பர்',
    'அக்டோபர்',
    'நவம்பர்',
    'டிசம்பர்',
  ];

  /// Formats an ISO-8601 date or date-time as a friendly readable date.
  static String readableDate(String iso, String languageCode) {
    final parsed = DateTime.tryParse(iso)?.toLocal();
    if (parsed == null) return iso;
    if (languageCode == 'ta') {
      return '${parsed.day} ${_monthsTa[parsed.month - 1]} ${parsed.year}';
    }
    return '${parsed.day} ${_monthsEn[parsed.month - 1]} ${parsed.year}';
  }

  /// Formats an ISO-8601 timestamp as a short local date and time.
  static String dateTime(String iso, String languageCode) {
    final parsed = DateTime.tryParse(iso)?.toLocal();
    if (parsed == null) return iso;
    final hour = parsed.hour % 12 == 0 ? 12 : parsed.hour % 12;
    final minute = parsed.minute.toString().padLeft(2, '0');
    final period = parsed.hour >= 12 ? 'PM' : 'AM';
    final date = readableDate(iso, languageCode);
    return '$date, $hour:$minute $period';
  }

  /// Reads the installed app version for display in Settings.
  static Future<String> appVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      final build = info.buildNumber.isEmpty ? '' : ' (${info.buildNumber})';
      return '${info.version}$build';
    } catch (_) {
      return '1.0.0';
    }
  }
}
