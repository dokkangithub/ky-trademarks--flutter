import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_html/html.dart' as html;

import '../resources/Route_Manager.dart';
import '../resources/StringManager.dart';

/// Arabic / English support.
///
/// Language is chosen in this order:
///   1. the URL on web:  `?lang=en`, `?lang=ar`, or a path starting with `/en` or `/ar`
///   2. the user's last choice (saved on the device)
///   3. Arabic
class AppLanguage {
  static const arabic = Locale('ar', 'EG');
  static const english = Locale('en', 'US');
  static const supported = [english, arabic];
  static const _prefKey = 'app_lang';

  static String? _fromUrl() {
    if (!kIsWeb) return null;
    final uri = Uri.base;
    final q = uri.queryParameters['lang'];
    if (q == 'en' || q == 'ar') return q;
    final segments = uri.pathSegments;
    if (segments.isNotEmpty && (segments.first == 'en' || segments.first == 'ar')) {
      return segments.first;
    }
    return null;
  }

  static Locale _toLocale(String? code) => code == 'en' ? english : arabic;

  static Future<Locale> resolveStartLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final fromUrl = _fromUrl();
    if (fromUrl != null) {
      await prefs.setString(_prefKey, fromUrl);
      return _toLocale(fromUrl);
    }
    return _toLocale(prefs.getString(_prefKey));
  }

  static bool isArabic(BuildContext context) =>
      context.locale.languageCode == 'ar';

  /// Switch to the other language and restart the UI so every screen
  /// (and any text cached in state) is rebuilt in the new language.
  static Future<void> toggle(BuildContext context) async {
    final next = isArabic(context) ? 'en' : 'ar';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, next);

    if (kIsWeb) {
      // Full reload: updates <html lang/dir>, page title and all state.
      html.window.location.assign('${Uri.base.origin}/?lang=$next');
      return;
    }
    if (!context.mounted) return;
    await context.setLocale(_toLocale(next));
    if (!context.mounted) return;
    Navigator.of(context, rootNavigator: true)
        .pushNamedAndRemoveUntil(Routes.splashRoute, (_) => false);
  }
}

/// Small "English / عربي" button. Use [light] on dark backgrounds.
class LanguageSwitchButton extends StatelessWidget {
  final bool light;
  const LanguageSwitchButton({super.key, this.light = false});

  @override
  Widget build(BuildContext context) {
    final color = light ? Colors.white : const Color(0xff155E7D);
    return Tooltip(
      message: 'language'.tr(),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => AppLanguage.toggle(context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: light ? Colors.white.withOpacity(0.1) : color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color.withOpacity(0.35)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.language, size: 18, color: color),
              const SizedBox(width: 6),
              Text(
                // Always shows the *other* language's name.
                AppLanguage.isArabic(context) ? 'English' : 'عربي',
                style: TextStyle(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  fontFamily: StringConstant.fontName,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
