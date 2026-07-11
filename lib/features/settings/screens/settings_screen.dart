import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/settings_provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../l10n/app_localizations.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = context.watch<SettingsProvider>();
    
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n?.settings ?? 'Settings'),
      ),
      body: ListView(
        children: [
          // Appearance
          _buildSectionHeader(context, l10n?.appearance ?? 'Appearance'),
          _buildThemeTile(context, settings, l10n),
          _buildLanguageTile(context, settings, l10n),
          _buildFontSizeTile(context, settings, l10n),
          _buildEditorThemeTile(context, settings, l10n),
          
          const Divider(height: 32),
          
          // Editor
          _buildSectionHeader(context, l10n?.editor ?? 'Editor'),
          SwitchListTile(
            secondary: const Icon(Icons.auto_save),
            title: Text(l10n?.autoSave ?? 'Auto Save'),
            subtitle: Text(l10n?.autoSaveDesc ?? 'Save notes automatically'),
            value: settings.autoSave,
            onChanged: settings.setAutoSave,
          ),
          SwitchListTile(
            secondary: const Icon(Icons.visibility),
            title: Text(l10n?.markdownPreview ?? 'Markdown Preview'),
            subtitle: Text(l10n?.markdownPreviewDesc ?? 'Show formatted preview'),
            value: settings.markdownPreview,
            onChanged: settings.setMarkdownPreview,
          ),
          
          const Divider(height: 32),
          
          // AI
          _buildSectionHeader(context, l10n?.aiSettings ?? 'AI Settings'),
          ListTile(
            leading: const Icon(Icons.key),
            title: Text(l10n?.aiApiKey ?? 'AI API Key'),
            subtitle: Text(
              settings.aiApiKey.isEmpty
                  ? (l10n?.notConfigured ?? 'Not configured')
                  : '••••••••••••',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showApiKeyDialog(context, settings, l10n),
          ),
          ListTile(
            leading: const Icon(Icons.psychology),
            title: Text(l10n?.aiModel ?? 'AI Model'),
            subtitle: Text(settings.aiModel),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showModelDialog(context, settings, l10n),
          ),
          
          const Divider(height: 32),
          
          // About
          _buildSectionHeader(context, l10n?.about ?? 'About'),
          ListTile(
            leading: const Icon(Icons.info),
            title: Text(l10n?.version ?? 'Version'),
            subtitle: const Text(AppConstants.appVersion),
          ),
          ListTile(
            leading: const Icon(Icons.code),
            title: Text(l10n?.openSource ?? 'Open Source'),
            subtitle: const Text('MIT License'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Open GitHub
            },
          ),
          ListTile(
            leading: const Icon(Icons.bug_report),
            title: Text(l10n?.reportBug ?? 'Report a Bug'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Open issue tracker
            },
          ),
          ListTile(
            leading: const Icon(Icons.star),
            title: Text(l10n?.rateApp ?? 'Rate App'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Open app store
            },
          ),
          
          const SizedBox(height: 32),
          
          // Reset
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ElevatedButton.icon(
              onPressed: () => _confirmReset(context, l10n),
              icon: const Icon(Icons.restore),
              label: Text(l10n?.resetSettings ?? 'Reset Settings'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
            ),
          ),
          
          const SizedBox(height: 32),
        ],
      ),
    );
  }
  
  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  
  Widget _buildThemeTile(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    String themeName;
    switch (settings.themeMode) {
      case ThemeMode.light:
        themeName = l10n?.light ?? 'Light';
        break;
      case ThemeMode.dark:
        themeName = l10n?.dark ?? 'Dark';
        break;
      default:
        themeName = l10n?.system ?? 'System';
    }
    
    return ListTile(
      leading: const Icon(Icons.palette),
      title: Text(l10n?.theme ?? 'Theme'),
      subtitle: Text(themeName),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showThemeDialog(context, settings, l10n),
    );
  }
  
  Widget _buildLanguageTile(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    final currentLang = '${settings.locale.languageCode}_${settings.locale.countryCode}';
    final langName = AppConstants.languageNames[currentLang] ?? currentLang;
    
    return ListTile(
      leading: const Icon(Icons.language),
      title: Text(l10n?.language ?? 'Language'),
      subtitle: Text(langName),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showLanguageDialog(context, settings, l10n),
    );
  }
  
  Widget _buildFontSizeTile(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    return ListTile(
      leading: const Icon(Icons.text_fields),
      title: Text(l10n?.fontSize ?? 'Font Size'),
      subtitle: Text(settings.fontSize),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showFontSizeDialog(context, settings, l10n),
    );
  }
  
  Widget _buildEditorThemeTile(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    return ListTile(
      leading: const Icon(Icons.code),
      title: Text(l10n?.editorTheme ?? 'Editor Theme'),
      subtitle: Text(settings.editorTheme),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _showEditorThemeDialog(context, settings, l10n),
    );
  }
  
  void _showThemeDialog(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.theme ?? 'Theme'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<ThemeMode>(
              title: Text(l10n?.light ?? 'Light'),
              value: ThemeMode.light,
              groupValue: settings.themeMode,
              onChanged: (value) {
                settings.setThemeMode(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<ThemeMode>(
              title: Text(l10n?.dark ?? 'Dark'),
              value: ThemeMode.dark,
              groupValue: settings.themeMode,
              onChanged: (value) {
                settings.setThemeMode(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<ThemeMode>(
              title: Text(l10n?.system ?? 'System'),
              value: ThemeMode.system,
              groupValue: settings.themeMode,
              onChanged: (value) {
                settings.setThemeMode(value!);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
  
  void _showLanguageDialog(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.language ?? 'Language'),
        content: SizedBox(
          width: double.maxFinite,
          height: 400,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: AppConstants.supportedLocales.length,
            itemBuilder: (context, index) {
              final locale = AppConstants.supportedLocales[index];
              final key = '${locale.languageCode}_${locale.countryCode}';
              final name = AppConstants.languageNames[key] ?? key;
              
              return RadioListTile<Locale>(
                title: Text(name),
                value: locale,
                groupValue: settings.locale,
                onChanged: (value) {
                  settings.setLocale(value!);
                  Navigator.pop(context);
                },
              );
            },
          ),
        ),
      ),
    );
  }
  
  void _showFontSizeDialog(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.fontSize ?? 'Font Size'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: Text(l10n?.small ?? 'Small'),
              value: 'small',
              groupValue: settings.fontSize,
              onChanged: (value) {
                settings.setFontSize(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: Text(l10n?.medium ?? 'Medium'),
              value: 'medium',
              groupValue: settings.fontSize,
              onChanged: (value) {
                settings.setFontSize(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: Text(l10n?.large ?? 'Large'),
              value: 'large',
              groupValue: settings.fontSize,
              onChanged: (value) {
                settings.setFontSize(value!);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
  
  void _showEditorThemeDialog(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    final themes = ['default', 'monokai', 'dracula', 'github', 'solarized'];
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.editorTheme ?? 'Editor Theme'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: themes.map((theme) {
            return RadioListTile<String>(
              title: Text(theme[0].toUpperCase() + theme.substring(1)),
              value: theme,
              groupValue: settings.editorTheme,
              onChanged: (value) {
                settings.setEditorTheme(value!);
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }
  
  void _showApiKeyDialog(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    final controller = TextEditingController(text: settings.aiApiKey);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.aiApiKey ?? 'AI API Key'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: l10n?.enterApiKey ?? 'Enter your API key',
          ),
          obscureText: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n?.cancel ?? 'Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              settings.setAIApiKey(controller.text);
              Navigator.pop(context);
            },
            child: Text(l10n?.save ?? 'Save'),
          ),
        ],
      ),
    );
  }
  
  void _showModelDialog(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    final models = [
      'gpt-3.5-turbo',
      'gpt-4',
      'gpt-4-turbo',
      'gpt-4o',
      'claude-3-opus',
      'claude-3-sonnet',
    ];
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.aiModel ?? 'AI Model'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: models.length,
            itemBuilder: (context, index) {
              return RadioListTile<String>(
                title: Text(models[index]),
                value: models[index],
                groupValue: settings.aiModel,
                onChanged: (value) {
                  settings.setAIModel(value!);
                  Navigator.pop(context);
                },
              );
            },
          ),
        ),
      ),
    );
  }
  
  void _confirmReset(BuildContext context, AppLocalizations? l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.resetSettings ?? 'Reset Settings'),
        content: Text(l10n?.resetConfirm ?? 'Are you sure you want to reset all settings?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n?.cancel ?? 'Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Reset settings
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n?.settingsReset ?? 'Settings reset to defaults'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: Text(l10n?.reset ?? 'Reset'),
          ),
        ],
      ),
    );
  }
}
