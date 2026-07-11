import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../core/constants/app_constants.dart';

class SettingsProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  Locale _locale = const Locale('en', 'US');
  bool _autoSave = true;
  bool _autoSync = true;
  int _syncInterval = 5; // minutes
  String _aiApiKey = '';
  String _aiModel = 'gpt-3.5-turbo';
  String _githubToken = '';
  String _githubRepo = '';
  String _githubBranch = 'main';
  String _githubUsername = '';
  bool _markdownPreview = true;
  String _fontSize = 'medium';
  String _editorTheme = 'default';
  
  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;
  bool get autoSave => _autoSave;
  bool get autoSync => _autoSync;
  int get syncInterval => _syncInterval;
  String get aiApiKey => _aiApiKey;
  String get aiModel => _aiModel;
  String get githubToken => _githubToken;
  String get githubRepo => _githubRepo;
  String get githubBranch => _githubBranch;
  String get githubUsername => _githubUsername;
  bool get markdownPreview => _markdownPreview;
  String get fontSize => _fontSize;
  String get editorTheme => _editorTheme;
  
  SettingsProvider() {
    _loadSettings();
  }
  
  Future<void> _loadSettings() async {
    final box = Hive.box(AppConstants.settingsBox);
    
    final themeModeString = box.get('themeMode', defaultValue: 'system');
    _themeMode = _stringToThemeMode(themeModeString);
    
    final languageCode = box.get('languageCode', defaultValue: 'en');
    final countryCode = box.get('countryCode', defaultValue: 'US');
    _locale = Locale(languageCode, countryCode);
    
    _autoSave = box.get('autoSave', defaultValue: true);
    _autoSync = box.get('autoSync', defaultValue: true);
    _syncInterval = box.get('syncInterval', defaultValue: 5);
    _aiApiKey = box.get('aiApiKey', defaultValue: '');
    _aiModel = box.get('aiModel', defaultValue: 'gpt-3.5-turbo');
    _githubToken = box.get('githubToken', defaultValue: '');
    _githubRepo = box.get('githubRepo', defaultValue: '');
    _githubBranch = box.get('githubBranch', defaultValue: 'main');
    _githubUsername = box.get('githubUsername', defaultValue: '');
    _markdownPreview = box.get('markdownPreview', defaultValue: true);
    _fontSize = box.get('fontSize', defaultValue: 'medium');
    _editorTheme = box.get('editorTheme', defaultValue: 'default');
    
    notifyListeners();
  }
  
  // Theme
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('themeMode', _themeModeToString(mode));
    notifyListeners();
  }
  
  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      default:
        return 'system';
    }
  }
  
  ThemeMode _stringToThemeMode(String value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }
  
  void toggleTheme() {
    if (_themeMode == ThemeMode.light) {
      setThemeMode(ThemeMode.dark);
    } else if (_themeMode == ThemeMode.dark) {
      setThemeMode(ThemeMode.system);
    } else {
      setThemeMode(ThemeMode.light);
    }
  }
  
  // Language
  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('languageCode', locale.languageCode);
    await box.put('countryCode', locale.countryCode ?? '');
    notifyListeners();
  }
  
  // Editor
  Future<void> setAutoSave(bool value) async {
    _autoSave = value;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('autoSave', value);
    notifyListeners();
  }
  
  Future<void> setMarkdownPreview(bool value) async {
    _markdownPreview = value;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('markdownPreview', value);
    notifyListeners();
  }
  
  Future<void> setFontSize(String size) async {
    _fontSize = size;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('fontSize', size);
    notifyListeners();
  }
  
  Future<void> setEditorTheme(String theme) async {
    _editorTheme = theme;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('editorTheme', theme);
    notifyListeners();
  }
  
  // Sync
  Future<void> setAutoSync(bool value) async {
    _autoSync = value;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('autoSync', value);
    notifyListeners();
  }
  
  Future<void> setSyncInterval(int minutes) async {
    _syncInterval = minutes;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('syncInterval', minutes);
    notifyListeners();
  }
  
  // AI
  Future<void> setAIApiKey(String key) async {
    _aiApiKey = key;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('aiApiKey', key);
    notifyListeners();
  }
  
  Future<void> setAIModel(String model) async {
    _aiModel = model;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('aiModel', model);
    notifyListeners();
  }
  
  // GitHub
  Future<void> setGitHubToken(String token) async {
    _githubToken = token;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('githubToken', token);
    notifyListeners();
  }
  
  Future<void> setGitHubRepo(String repo) async {
    _githubRepo = repo;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('githubRepo', repo);
    notifyListeners();
  }
  
  Future<void> setGitHubBranch(String branch) async {
    _githubBranch = branch;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('githubBranch', branch);
    notifyListeners();
  }
  
  Future<void> setGitHubUsername(String username) async {
    _githubUsername = username;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put('githubUsername', username);
    notifyListeners();
  }
}
