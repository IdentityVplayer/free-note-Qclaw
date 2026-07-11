import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/sync_provider.dart';
import '../../../providers/settings_provider.dart';
import '../../../providers/notes_provider.dart';
import '../../../l10n/app_localizations.dart';

class SyncScreen extends StatefulWidget {
  const SyncScreen({super.key});

  @override
  State<SyncScreen> createState() => _SyncScreenState();
}

class _SyncScreenState extends State<SyncScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final syncProvider = context.watch<SyncProvider>();
    final settings = context.watch<SettingsProvider>();
    
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n?.githubSync ?? 'GitHub Sync'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sync Status Card
            _buildSyncStatusCard(context, syncProvider, l10n),
            
            const SizedBox(height: 24),
            
            // Configuration
            Text(
              l10n?.configuration ?? 'Configuration',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            
            _buildConfigCard(context, settings, l10n),
            
            const SizedBox(height: 24),
            
            // Sync Actions
            Text(
              l10n?.syncActions ?? 'Sync Actions',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            
            _buildSyncActions(context, settings, syncProvider, l10n),
            
            const SizedBox(height: 24),
            
            // Info
            Text(
              l10n?.howItWorks ?? 'How it works',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            
            _buildInfoCard(context, l10n),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSyncStatusCard(BuildContext context, SyncProvider sync, AppLocalizations? l10n) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  sync.isSyncing
                      ? Icons.sync
                      : sync.error != null
                          ? Icons.error_outline
                          : Icons.cloud_done,
                  color: sync.isSyncing
                      ? Theme.of(context).colorScheme.primary
                      : sync.error != null
                          ? Colors.red
                          : Colors.green,
                ),
                const SizedBox(width: 12),
                Text(
                  sync.isSyncing
                      ? (l10n?.syncing ?? 'Syncing...')
                      : sync.error != null
                          ? (l10n?.syncFailed ?? 'Sync Failed')
                          : (l10n?.readyToSync ?? 'Ready to sync'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            if (sync.isSyncing) ...[
              const SizedBox(height: 16),
              LinearProgressIndicator(value: sync.syncProgress),
              const SizedBox(height: 8),
              Text(
                sync.syncStatus,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            if (sync.lastSyncTime != null) ...[
              const SizedBox(height: 8),
              Text(
                '${l10n?.lastSync ?? 'Last sync'}: ${sync.lastSyncTime}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
  
  Widget _buildConfigCard(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.key),
            title: Text(l10n?.githubToken ?? 'GitHub Token'),
            subtitle: Text(
              settings.githubToken.isEmpty
                  ? (l10n?.notConfigured ?? 'Not configured')
                  : '••••••••••••',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showTokenDialog(context, settings, l10n),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.person),
            title: Text(l10n?.username ?? 'Username'),
            subtitle: Text(settings.githubUsername.isEmpty ? '—' : settings.githubUsername),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showUsernameDialog(context, settings, l10n),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.folder),
            title: Text(l10n?.repository ?? 'Repository'),
            subtitle: Text(settings.githubRepo.isEmpty ? '—' : settings.githubRepo),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showRepoDialog(context, settings, l10n),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.call_split),
            title: Text(l10n?.branch ?? 'Branch'),
            subtitle: Text(settings.githubBranch),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showBranchDialog(context, settings, l10n),
          ),
          const Divider(height: 1),
          SwitchListTile(
            secondary: const Icon(Icons.sync),
            title: Text(l10n?.autoSync ?? 'Auto Sync'),
            subtitle: Text(l10n?.autoSyncDesc ?? 'Sync notes automatically'),
            value: settings.autoSync,
            onChanged: settings.setAutoSync,
          ),
          if (settings.autoSync)
            ListTile(
              leading: const Icon(Icons.timer),
              title: Text(l10n?.syncInterval ?? 'Sync Interval'),
              subtitle: Text('${settings.syncInterval} ${l10n?.minutes ?? 'minutes'}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showIntervalDialog(context, settings, l10n),
            ),
        ],
      ),
    );
  }
  
  Widget _buildSyncActions(BuildContext context, SettingsProvider settings, SyncProvider sync, AppLocalizations? l10n) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: sync.isSyncing
                ? null
                : () => _pushToGitHub(context, settings, sync, l10n),
            icon: const Icon(Icons.cloud_upload),
            label: Text(l10n?.push ?? 'Push'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: sync.isSyncing
                ? null
                : () => _pullFromGitHub(context, settings, sync, l10n),
            icon: const Icon(Icons.cloud_download),
            label: Text(l10n?.pull ?? 'Pull'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildInfoCard(BuildContext context, AppLocalizations? l10n) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoItem(
              context,
              Icons.push_pin,
              l10n?.pushDesc ?? 'Push uploads your local notes to GitHub',
            ),
            const SizedBox(height: 12),
            _buildInfoItem(
              context,
              Icons.download,
              l10n?.pullDesc ?? 'Pull downloads notes from GitHub',
            ),
            const SizedBox(height: 12),
            _buildInfoItem(
              context,
              Icons.merge,
              l10n?.mergeDesc ?? 'Notes are stored as Markdown files',
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInfoItem(BuildContext context, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
  
  void _showTokenDialog(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    final controller = TextEditingController(text: settings.githubToken);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.githubToken ?? 'GitHub Token'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: l10n?.enterToken ?? 'Enter your GitHub token',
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
              settings.setGitHubToken(controller.text);
              Navigator.pop(context);
            },
            child: Text(l10n?.save ?? 'Save'),
          ),
        ],
      ),
    );
  }
  
  void _showUsernameDialog(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    final controller = TextEditingController(text: settings.githubUsername);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.username ?? 'Username'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: l10n?.enterUsername ?? 'Enter your GitHub username',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n?.cancel ?? 'Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              settings.setGitHubUsername(controller.text);
              Navigator.pop(context);
            },
            child: Text(l10n?.save ?? 'Save'),
          ),
        ],
      ),
    );
  }
  
  void _showRepoDialog(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    final controller = TextEditingController(text: settings.githubRepo);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.repository ?? 'Repository'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: l10n?.enterRepo ?? 'Enter repository name',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n?.cancel ?? 'Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              settings.setGitHubRepo(controller.text);
              Navigator.pop(context);
            },
            child: Text(l10n?.save ?? 'Save'),
          ),
        ],
      ),
    );
  }
  
  void _showBranchDialog(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    final controller = TextEditingController(text: settings.githubBranch);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.branch ?? 'Branch'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: l10n?.enterBranch ?? 'Enter branch name',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n?.cancel ?? 'Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              settings.setGitHubBranch(controller.text);
              Navigator.pop(context);
            },
            child: Text(l10n?.save ?? 'Save'),
          ),
        ],
      ),
    );
  }
  
  void _showIntervalDialog(BuildContext context, SettingsProvider settings, AppLocalizations? l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.syncInterval ?? 'Sync Interval'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [5, 10, 15, 30, 60].map((minutes) {
            return RadioListTile<int>(
              title: Text('$minutes ${l10n?.minutes ?? 'minutes'}'),
              value: minutes,
              groupValue: settings.syncInterval,
              onChanged: (value) {
                settings.setSyncInterval(value!);
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }
  
  Future<void> _pushToGitHub(BuildContext context, SettingsProvider settings, SyncProvider sync, AppLocalizations? l10n) async {
    if (settings.githubToken.isEmpty || settings.githubUsername.isEmpty || settings.githubRepo.isEmpty) {
      _showError(context, l10n?.configureFirst ?? 'Please configure GitHub settings first');
      return;
    }
    
    final notes = context.read<NotesProvider>().allNotes;
    
    final success = await sync.syncToGitHub(
      token: settings.githubToken,
      username: settings.githubUsername,
      repo: settings.githubRepo,
      branch: settings.githubBranch,
      notes: notes,
    );
    
    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n?.syncSuccess ?? 'Sync completed successfully'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }
  
  Future<void> _pullFromGitHub(BuildContext context, SettingsProvider settings, SyncProvider sync, AppLocalizations? l10n) async {
    if (settings.githubToken.isEmpty || settings.githubUsername.isEmpty || settings.githubRepo.isEmpty) {
      _showError(context, l10n?.configureFirst ?? 'Please configure GitHub settings first');
      return;
    }
    
    final notes = await sync.pullFromGitHub(
      token: settings.githubToken,
      username: settings.githubUsername,
      repo: settings.githubRepo,
      branch: settings.githubBranch,
    );
    
    if (notes.isNotEmpty && mounted) {
      // Merge notes
      final notesProvider = context.read<NotesProvider>();
      for (final note in notes) {
        // Check if note exists
        final existing = notesProvider.allNotes.where((n) => n.id == note.id).firstOrNull;
        if (existing == null) {
          await notesProvider.createNote(
            title: note.title,
            content: note.content,
            tags: note.tags,
            folder: note.folder,
          );
        }
      }
      
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${l10n?.pulled ?? 'Pulled'} ${notes.length} ${l10n?.notes ?? 'notes'}'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }
  
  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }
}
