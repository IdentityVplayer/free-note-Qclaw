import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      AppLocalizationsDelegate();

  // App
  String get appName => _getString('appName', 'Free Note');
  String get freeNote => _getString('freeNote', 'Free Note');
  
  // Navigation
  String get notes => _getString('notes', 'Notes');
  String get ai => _getString('ai', 'AI');
  String get sync => _getString('sync', 'Sync');
  String get plugins => _getString('plugins', 'Plugins');
  String get settings => _getString('settings', 'Settings');
  
  // Notes
  String get searchNotes => _getString('searchNotes', 'Search notes...');
  String get allNotes => _getString('allNotes', 'All Notes');
  String get favorites => _getString('favorites', 'Favorites');
  String get folders => _getString('folders', 'Folders');
  String get noNotesYet => _getString('noNotesYet', 'No notes yet');
  String get tapToCreate => _getString('tapToCreate', 'Tap + to create your first note');
  String get untitled => _getString('untitled', 'Untitled');
  String get title => _getString('title', 'Title');
  String get startWriting => _getString('startWriting', 'Start writing...');
  String get deleteNote => _getString('deleteNote', 'Delete Note');
  String get deleteConfirm => _getString('deleteConfirm', 'Are you sure you want to delete this note?');
  String get delete => _getString('delete', 'Delete');
  String get cancel => _getString('cancel', 'Cancel');
  String get save => _getString('save', 'Save');
  String get editTags => _getString('editTags', 'Edit Tags');
  String get enterTags => _getString('enterTags', 'Enter tags (comma separated)');
  String get addFavorite => _getString('addFavorite', 'Add Favorite');
  String get removeFavorite => _getString('removeFavorite', 'Remove Favorite');
  
  // Sorting
  String get sortBy => _getString('sortBy', 'Sort by');
  String get lastModified => _getString('lastModified', 'Last Modified');
  String get createdDate => _getString('createdDate', 'Created Date');
  
  // AI
  String get aiAssistant => _getString('aiAssistant', 'AI Assistant');
  String get aiGreeting => _getString('aiGreeting', 'Hi! How can I help you?');
  String get aiCapabilities => _getString('aiCapabilities', 'I can help you write, edit, summarize, and more');
  String get askAI => _getString('askAI', 'Ask AI...');
  String get aiComplete => _getString('aiComplete', 'AI Complete');
  String get aiImprove => _getString('aiImprove', 'AI Improve');
  String get aiSummarize => _getString('aiSummarize', 'AI Summarize');
  String get aiApiKeyRequired => _getString('aiApiKeyRequired', 'Please configure AI API key in settings');
  String get writePoem => _getString('writePoem', 'Write a poem');
  String get summarize => _getString('summarize', 'Summarize text');
  String get translate => _getString('translate', 'Translate');
  String get generateIdeas => _getString('generateIdeas', 'Generate ideas');
  String get fixGrammar => _getString('fixGrammar', 'Fix grammar');
  String get changeTone => _getString('changeTone', 'Change tone');
  
  // Sync
  String get githubSync => _getString('githubSync', 'GitHub Sync');
  String get configuration => _getString('configuration', 'Configuration');
  String get githubToken => _getString('githubToken', 'GitHub Token');
  String get notConfigured => _getString('notConfigured', 'Not configured');
  String get username => _getString('username', 'Username');
  String get repository => _getString('repository', 'Repository');
  String get branch => _getString('branch', 'Branch');
  String get autoSync => _getString('autoSync', 'Auto Sync');
  String get autoSyncDesc => _getString('autoSyncDesc', 'Sync notes automatically');
  String get syncInterval => _getString('syncInterval', 'Sync Interval');
  String get minutes => _getString('minutes', 'minutes');
  String get syncActions => _getString('syncActions', 'Sync Actions');
  String get push => _getString('push', 'Push');
  String get pull => _getString('pull', 'Pull');
  String get howItWorks => _getString('howItWorks', 'How it works');
  String get pushDesc => _getString('pushDesc', 'Push uploads your local notes to GitHub');
  String get pullDesc => _getString('pullDesc', 'Pull downloads notes from GitHub');
  String get mergeDesc => _getString('mergeDesc', 'Notes are stored as Markdown files');
  String get syncing => _getString('syncing', 'Syncing...');
  String get syncFailed => _getString('syncFailed', 'Sync Failed');
  String get readyToSync => _getString('readyToSync', 'Ready to sync');
  String get lastSync => _getString('lastSync', 'Last sync');
  String get enterToken => _getString('enterToken', 'Enter your GitHub token');
  String get enterUsername => _getString('enterUsername', 'Enter your GitHub username');
  String get enterRepo => _getString('enterRepo', 'Enter repository name');
  String get enterBranch => _getString('enterBranch', 'Enter branch name');
  String get configureFirst => _getString('configureFirst', 'Please configure GitHub settings first');
  String get syncSuccess => _getString('syncSuccess', 'Sync completed successfully');
  String get pulled => _getString('pulled', 'Pulled');
  
  // Plugins
  String get installed => _getString('installed', 'Installed');
  String get available => _getString('available', 'Available');
  String get noPlugins => _getString('noPlugins', 'No plugins installed');
  String get browsePlugins => _getString('browsePlugins', 'Browse available plugins to get started');
  String get install => _getString('install', 'Install');
  
  // Settings
  String get appearance => _getString('appearance', 'Appearance');
  String get theme => _getString('theme', 'Theme');
  String get light => _getString('light', 'Light');
  String get dark => _getString('dark', 'Dark');
  String get system => _getString('system', 'System');
  String get language => _getString('language', 'Language');
  String get fontSize => _getString('fontSize', 'Font Size');
  String get small => _getString('small', 'Small');
  String get medium => _getString('medium', 'Medium');
  String get large => _getString('large', 'Large');
  String get editorTheme => _getString('editorTheme', 'Editor Theme');
  String get editor => _getString('editor', 'Editor');
  String get autoSave => _getString('autoSave', 'Auto Save');
  String get autoSaveDesc => _getString('autoSaveDesc', 'Save notes automatically');
  String get markdownPreview => _getString('markdownPreview', 'Markdown Preview');
  String get markdownPreviewDesc => _getString('markdownPreviewDesc', 'Show formatted preview');
  String get aiSettings => _getString('aiSettings', 'AI Settings');
  String get aiApiKey => _getString('aiApiKey', 'AI API Key');
  String get aiModel => _getString('aiModel', 'AI Model');
  String get enterApiKey => _getString('enterApiKey', 'Enter your API key');
  String get about => _getString('about', 'About');
  String get version => _getString('version', 'Version');
  String get openSource => _getString('openSource', 'Open Source');
  String get reportBug => _getString('reportBug', 'Report a Bug');
  String get rateApp => _getString('rateApp', 'Rate App');
  String get resetSettings => _getString('resetSettings', 'Reset Settings');
  String get resetConfirm => _getString('resetConfirm', 'Are you sure you want to reset all settings?');
  String get reset => _getString('reset', 'Reset');
  String get settingsReset => _getString('settingsReset', 'Settings reset to defaults');

  String _getString(String key, String fallback) {
    final strings = _localizedStrings[locale.languageCode] ?? {};
    return strings[key] ?? fallback;
  }

  static final Map<String, Map<String, String>> _localizedStrings = {
    'en': {
      'appName': 'Free Note',
      'freeNote': 'Free Note',
      'notes': 'Notes',
      'ai': 'AI',
      'sync': 'Sync',
      'plugins': 'Plugins',
      'settings': 'Settings',
      'searchNotes': 'Search notes...',
      'allNotes': 'All Notes',
      'favorites': 'Favorites',
      'folders': 'Folders',
      'noNotesYet': 'No notes yet',
      'tapToCreate': 'Tap + to create your first note',
      'untitled': 'Untitled',
      'title': 'Title',
      'startWriting': 'Start writing...',
      'deleteNote': 'Delete Note',
      'deleteConfirm': 'Are you sure you want to delete this note?',
      'delete': 'Delete',
      'cancel': 'Cancel',
      'save': 'Save',
      'editTags': 'Edit Tags',
      'enterTags': 'Enter tags (comma separated)',
      'addFavorite': 'Add Favorite',
      'removeFavorite': 'Remove Favorite',
      'sortBy': 'Sort by',
      'lastModified': 'Last Modified',
      'createdDate': 'Created Date',
      'aiAssistant': 'AI Assistant',
      'aiGreeting': 'Hi! How can I help you?',
      'aiCapabilities': 'I can help you write, edit, summarize, and more',
      'askAI': 'Ask AI...',
      'aiComplete': 'AI Complete',
      'aiImprove': 'AI Improve',
      'aiSummarize': 'AI Summarize',
      'aiApiKeyRequired': 'Please configure AI API key in settings',
      'writePoem': 'Write a poem',
      'summarize': 'Summarize text',
      'translate': 'Translate',
      'generateIdeas': 'Generate ideas',
      'fixGrammar': 'Fix grammar',
      'changeTone': 'Change tone',
      'githubSync': 'GitHub Sync',
      'configuration': 'Configuration',
      'githubToken': 'GitHub Token',
      'notConfigured': 'Not configured',
      'username': 'Username',
      'repository': 'Repository',
      'branch': 'Branch',
      'autoSync': 'Auto Sync',
      'autoSyncDesc': 'Sync notes automatically',
      'syncInterval': 'Sync Interval',
      'minutes': 'minutes',
      'syncActions': 'Sync Actions',
      'push': 'Push',
      'pull': 'Pull',
      'howItWorks': 'How it works',
      'pushDesc': 'Push uploads your local notes to GitHub',
      'pullDesc': 'Pull downloads notes from GitHub',
      'mergeDesc': 'Notes are stored as Markdown files',
      'syncing': 'Syncing...',
      'syncFailed': 'Sync Failed',
      'readyToSync': 'Ready to sync',
      'lastSync': 'Last sync',
      'enterToken': 'Enter your GitHub token',
      'enterUsername': 'Enter your GitHub username',
      'enterRepo': 'Enter repository name',
      'enterBranch': 'Enter branch name',
      'configureFirst': 'Please configure GitHub settings first',
      'syncSuccess': 'Sync completed successfully',
      'pulled': 'Pulled',
      'installed': 'Installed',
      'available': 'Available',
      'noPlugins': 'No plugins installed',
      'browsePlugins': 'Browse available plugins to get started',
      'install': 'Install',
      'appearance': 'Appearance',
      'theme': 'Theme',
      'light': 'Light',
      'dark': 'Dark',
      'system': 'System',
      'language': 'Language',
      'fontSize': 'Font Size',
      'small': 'Small',
      'medium': 'Medium',
      'large': 'Large',
      'editorTheme': 'Editor Theme',
      'editor': 'Editor',
      'autoSave': 'Auto Save',
      'autoSaveDesc': 'Save notes automatically',
      'markdownPreview': 'Markdown Preview',
      'markdownPreviewDesc': 'Show formatted preview',
      'aiSettings': 'AI Settings',
      'aiApiKey': 'AI API Key',
      'aiModel': 'AI Model',
      'enterApiKey': 'Enter your API key',
      'about': 'About',
      'version': 'Version',
      'openSource': 'Open Source',
      'reportBug': 'Report a Bug',
      'rateApp': 'Rate App',
      'resetSettings': 'Reset Settings',
      'resetConfirm': 'Are you sure you want to reset all settings?',
      'reset': 'Reset',
      'settingsReset': 'Settings reset to defaults',
    },
    'zh': {
      'appName': '自由笔记',
      'freeNote': '自由笔记',
      'notes': '笔记',
      'ai': 'AI',
      'sync': '同步',
      'plugins': '插件',
      'settings': '设置',
      'searchNotes': '搜索笔记...',
      'allNotes': '全部笔记',
      'favorites': '收藏',
      'folders': '文件夹',
      'noNotesYet': '暂无笔记',
      'tapToCreate': '点击 + 创建第一篇笔记',
      'untitled': '无标题',
      'title': '标题',
      'startWriting': '开始写作...',
      'deleteNote': '删除笔记',
      'deleteConfirm': '确定要删除这篇笔记吗？',
      'delete': '删除',
      'cancel': '取消',
      'save': '保存',
      'editTags': '编辑标签',
      'enterTags': '输入标签（逗号分隔）',
      'addFavorite': '添加收藏',
      'removeFavorite': '取消收藏',
      'sortBy': '排序方式',
      'lastModified': '最后修改',
      'createdDate': '创建日期',
      'aiAssistant': 'AI 助手',
      'aiGreeting': '你好！有什么可以帮助你的？',
      'aiCapabilities': '我可以帮你写作、编辑、总结等等',
      'askAI': '问 AI...',
      'aiComplete': 'AI 补全',
      'aiImprove': 'AI 改进',
      'aiSummarize': 'AI 总结',
      'aiApiKeyRequired': '请在设置中配置 AI API 密钥',
      'writePoem': '写一首诗',
      'summarize': '总结文本',
      'translate': '翻译',
      'generateIdeas': '生成创意',
      'fixGrammar': '修正语法',
      'changeTone': '改变语气',
      'githubSync': 'GitHub 同步',
      'configuration': '配置',
      'githubToken': 'GitHub 令牌',
      'notConfigured': '未配置',
      'username': '用户名',
      'repository': '仓库',
      'branch': '分支',
      'autoSync': '自动同步',
      'autoSyncDesc': '自动同步笔记',
      'syncInterval': '同步间隔',
      'minutes': '分钟',
      'syncActions': '同步操作',
      'push': '推送',
      'pull': '拉取',
      'howItWorks': '工作原理',
      'pushDesc': '推送将本地笔记上传到 GitHub',
      'pullDesc': '拉取从 GitHub 下载笔记',
      'mergeDesc': '笔记以 Markdown 文件存储',
      'syncing': '同步中...',
      'syncFailed': '同步失败',
      'readyToSync': '准备同步',
      'lastSync': '最后同步',
      'enterToken': '输入你的 GitHub 令牌',
      'enterUsername': '输入你的 GitHub 用户名',
      'enterRepo': '输入仓库名称',
      'enterBranch': '输入分支名称',
      'configureFirst': '请先配置 GitHub 设置',
      'syncSuccess': '同步成功完成',
      'pulled': '已拉取',
      'installed': '已安装',
      'available': '可用',
      'noPlugins': '未安装插件',
      'browsePlugins': '浏览可用插件以开始使用',
      'install': '安装',
      'appearance': '外观',
      'theme': '主题',
      'light': '浅色',
      'dark': '深色',
      'system': '跟随系统',
      'language': '语言',
      'fontSize': '字体大小',
      'small': '小',
      'medium': '中',
      'large': '大',
      'editorTheme': '编辑器主题',
      'editor': '编辑器',
      'autoSave': '自动保存',
      'autoSaveDesc': '自动保存笔记',
      'markdownPreview': 'Markdown 预览',
      'markdownPreviewDesc': '显示格式化预览',
      'aiSettings': 'AI 设置',
      'aiApiKey': 'AI API 密钥',
      'aiModel': 'AI 模型',
      'enterApiKey': '输入你的 API 密钥',
      'about': '关于',
      'version': '版本',
      'openSource': '开源',
      'reportBug': '报告问题',
      'rateApp': '评价应用',
      'resetSettings': '重置设置',
      'resetConfirm': '确定要重置所有设置吗？',
      'reset': '重置',
      'settingsReset': '设置已重置为默认值',
    },
    'ja': {
      'appName': 'フリーノート',
      'notes': 'ノート',
      'ai': 'AI',
      'sync': '同期',
      'plugins': 'プラグイン',
      'settings': '設定',
    },
    'ko': {
      'appName': '프리 노트',
      'notes': '노트',
      'ai': 'AI',
      'sync': '동기화',
      'plugins': '플러그인',
      'settings': '설정',
    },
  };
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'zh', 'ja', 'ko', 'es', 'fr', 'de', 'ru', 'pt', 'ar']
        .contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
