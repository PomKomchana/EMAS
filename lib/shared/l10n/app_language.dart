import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/date_constants.dart';
import 'translations_en.dart';

/// Languages the app can be shown in. English is the default. [AppLanguage]
enum AppLanguage { en, th }

const _languagePrefKey = 'app_language';

AppLanguage _appLanguage = AppLanguage.en;

/// The language in use now [appLanguage]
AppLanguage get appLanguage => _appLanguage;

/// Reads the saved language. Call once before runApp. [loadAppLanguage]
Future<void> loadAppLanguage() async {
  final prefs = await SharedPreferences.getInstance();
  _appLanguage = prefs.getString(_languagePrefKey) == 'th'
      ? AppLanguage.th
      : AppLanguage.en;
}

/// Switches the language, redraws every open page, and saves the choice.
/// Pages keep their state (tab, scroll position, form input). [setAppLanguage]
Future<void> setAppLanguage(AppLanguage language) async {
  if (language == _appLanguage) return;
  _appLanguage = language;

  void rebuild(Element element) {
    element.markNeedsBuild();
    element.visitChildren(rebuild);
  }

  WidgetsBinding.instance.rootElement?.visitChildren(rebuild);

  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(_languagePrefKey, language.name);
}

/// Text in the current language. The Thai text is the key, so it also works on
/// values stored in Thai in Firestore (status, building name). Text with no
/// translation is returned as it is. {0}, {1}... are replaced by [args]. [tr]
String tr(String text, [List<Object?> args = const []]) {
  final template = _appLanguage == AppLanguage.en
      ? (translationsEn[text] ?? text)
      : text;
  if (args.isEmpty) return template;

  return template.replaceAllMapped(
    RegExp(r'\{(\d+)\}'),
    (match) => '${args[int.parse(match.group(1)!)]}',
  );
}

/// Full date text for display. Dates are stored in Thai:
/// "25 กรกฎาคม 2026 เวลา 12:27" -> "25 July 2026, 12:27" [trDate]
String trDate(String thaiDate) {
  if (_appLanguage == AppLanguage.th) return thaiDate;

  var result = thaiDate;
  for (final month in thaiMonths) {
    result = result.replaceAll(month, tr(month));
  }
  return result.replaceAll(' เวลา ', ', ');
}
