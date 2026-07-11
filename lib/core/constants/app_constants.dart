import 'dart:ui';

class AppConstants {
  static const String appName = 'Free Note';
  static const String appVersion = '1.0.0';
  
  // Supported Languages
  static const List<Locale> supportedLocales = [
    Locale('en', 'US'),
    Locale('zh', 'CN'),
    Locale('ja', 'JP'),
    Locale('ko', 'KR'),
    Locale('es', 'ES'),
    Locale('fr', 'FR'),
    Locale('de', 'DE'),
    Locale('ru', 'RU'),
    Locale('pt', 'BR'),
    Locale('ar', 'SA'),
  ];
  
  // Language Names
  static const Map<String, String> languageNames = {
    'en_US': 'English',
    'zh_CN': '简体中文',
    'ja_JP': '日本語',
    'ko_KR': '한국어',
    'es_ES': 'Español',
    'fr_FR': 'Français',
    'de_DE': 'Deutsch',
    'ru_RU': 'Русский',
    'pt_BR': 'Português',
    'ar_SA': 'العربية',
  };
  
  // Storage Keys
  static const String notesBox = 'notes';
  static const String settingsBox = 'settings';
  static const String pluginsBox = 'plugins';
  
  // AI
  static const String defaultAIModel = 'gpt-3.5-turbo';
  static const int maxTokens = 2000;
  
  // GitHub
  static const String defaultBranch = 'main';
  static const String notesFolder = 'notes';
  static const String syncInterval = '5'; // minutes
}
