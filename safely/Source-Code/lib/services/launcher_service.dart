import 'package:url_launcher/url_launcher.dart';

/// Opens phone calls and official web links in external apps.
class LauncherService {
  LauncherService._();

  static Future<bool> callNumber(String number) {
    final sanitized = number.replaceAll(RegExp(r'[^0-9+]'), '');
    return launchExternal(Uri(scheme: 'tel', path: sanitized));
  }

  static Future<bool> openWebsite(String url) {
    final uri = Uri.tryParse(url.trim());
    if (uri == null || !uri.hasScheme) return Future.value(false);
    return launchExternal(uri);
  }

  static Future<bool> launchExternal(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }
}
