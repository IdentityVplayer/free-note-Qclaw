import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/plugin_model.dart';
import '../../../providers/settings_provider.dart';
import '../../../l10n/app_localizations.dart';

class PluginsScreen extends StatefulWidget {
  const PluginsScreen({super.key});

  @override
  State<PluginsScreen> createState() => _PluginsScreenState();
}

class _PluginsScreenState extends State<PluginsScreen> {
  final List<Plugin> _availablePlugins = [
    Plugin(
      id: 'theme_pack',
      name: 'Theme Pack',
      description: 'Additional themes: Ocean, Forest, Sunset, Midnight',
      version: '1.0.0',
      author: 'Free Note',
      installedAt: DateTime.now(),
    ),
    Plugin(
      id: 'latex_support',
      name: 'LaTeX Support',
      description: 'Write mathematical equations with LaTeX syntax',
      version: '1.0.0',
      author: 'Free Note',
      installedAt: DateTime.now(),
    ),
    Plugin(
      id: 'mermaid_diagrams',
      name: 'Mermaid Diagrams',
      description: 'Create flowcharts, sequence diagrams, and more',
      version: '1.0.0',
      author: 'Free Note',
      installedAt: DateTime.now(),
    ),
    Plugin(
      id: 'code_highlight',
      name: 'Code Highlight',
      description: 'Syntax highlighting for 100+ programming languages',
      version: '1.0.0',
      author: 'Free Note',
      installedAt: DateTime.now(),
    ),
    Plugin(
      id: 'emoji_picker',
      name: 'Emoji Picker',
      description: 'Quick emoji insertion with search and categories',
      version: '1.0.0',
      author: 'Free Note',
      installedAt: DateTime.now(),
    ),
    Plugin(
      id: 'word_count',
      name: 'Word Count',
      description: 'Real-time word, character, and paragraph count',
      version: '1.0.0',
      author: 'Free Note',
      installedAt: DateTime.now(),
    ),
    Plugin(
      id: 'export_pdf',
      name: 'Export to PDF',
      description: 'Export notes as beautifully formatted PDFs',
      version: '1.0.0',
      author: 'Free Note',
      installedAt: DateTime.now(),
    ),
    Plugin(
      id: 'voice_notes',
      name: 'Voice Notes',
      description: 'Record and transcribe voice notes',
      version: '1.0.0',
      author: 'Free Note',
      installedAt: DateTime.now(),
    ),
    Plugin(
      id: 'templates',
      name: 'Note Templates',
      description: 'Pre-designed templates for common note types',
      version: '1.0.0',
      author: 'Free Note',
      installedAt: DateTime.now(),
    ),
    Plugin(
      id: 'focus_mode',
      name: 'Focus Mode',
      description: 'Distraction-free writing environment',
      version: '1.0.0',
      author: 'Free Note',
      installedAt: DateTime.now(),
    ),
  ];
  
  final Set<String> _installedPlugins = {'theme_pack', 'code_highlight', 'word_count'};
  
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n?.plugins ?? 'Plugins'),
          bottom: TabBar(
            tabs: [
              Tab(text: l10n?.installed ?? 'Installed'),
              Tab(text: l10n?.available ?? 'Available'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildInstalledList(context, l10n),
            _buildAvailableList(context, l10n),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInstalledList(BuildContext context, AppLocalizations? l10n) {
    final installed = _availablePlugins.where((p) => _installedPlugins.contains(p.id)).toList();
    
    if (installed.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.extension_off,
              size: 80,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              l10n?.noPlugins ?? 'No plugins installed',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              l10n?.browsePlugins ?? 'Browse available plugins to get started',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
          ],
        ),
      );
    }
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: installed.length,
      itemBuilder: (context, index) => _buildPluginCard(context, installed[index], true, l10n),
    );
  }
  
  Widget _buildAvailableList(BuildContext context, AppLocalizations? l10n) {
    final available = _availablePlugins.where((p) => !_installedPlugins.contains(p.id)).toList();
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: available.length,
      itemBuilder: (context, index) => _buildPluginCard(context, available[index], false, l10n),
    );
  }
  
  Widget _buildPluginCard(BuildContext context, Plugin plugin, bool isInstalled, AppLocalizations? l10n) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.extension,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plugin.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'v${plugin.version} • ${plugin.author}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              plugin.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                if (isInstalled) ...[
                  OutlinedButton.icon(
                    onPressed: () => _showPluginSettings(context, plugin, l10n),
                    icon: const Icon(Icons.settings),
                    label: Text(l10n?.settings ?? 'Settings'),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => _uninstallPlugin(plugin.id),
                    icon: const Icon(Icons.delete_outline),
                    color: Colors.red,
                  ),
                ] else ...[
                  ElevatedButton.icon(
                    onPressed: () => _installPlugin(plugin.id),
                    icon: const Icon(Icons.download),
                    label: Text(l10n?.install ?? 'Install'),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  void _installPlugin(String pluginId) {
    setState(() {
      _installedPlugins.add(pluginId);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Plugin installed successfully'),
        backgroundColor: Colors.green,
      ),
    );
  }
  
  void _uninstallPlugin(String pluginId) {
    setState(() {
      _installedPlugins.remove(pluginId);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Plugin uninstalled'),
        backgroundColor: Colors.orange,
      ),
    );
  }
  
  void _showPluginSettings(BuildContext context, Plugin plugin, AppLocalizations? l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(plugin.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Version: ${plugin.version}'),
            Text('Author: ${plugin.author}'),
            const SizedBox(height: 16),
            Text(plugin.description),
            const SizedBox(height: 16),
            const Text('No additional settings available.'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
