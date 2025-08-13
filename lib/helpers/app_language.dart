import 'dart:ui';

enum Language {
  english('en', 'US', '🇺🇸', 'English'),
  french('fr', 'FR', '🇫🇷', 'French / Français'),
  spanish('es', 'ES', '🇪🇸', 'Spanish / Español');

  final String languageCode;
  final String countryCode;
  final String flag;
  final String displayName;

  const Language(
      this.languageCode, this.countryCode, this.flag, this.displayName);

  // Get Locale for GetX
  Locale get locale => Locale(languageCode, countryCode);

  // Convert string code to Language enum
  static Language fromCode(String code) {
    return Language.values.firstWhere(
      (lang) => lang.languageCode == code,
      orElse: () => Language.english,
    );
  }
}
