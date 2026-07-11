import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_markdown_selection_area/flutter_markdown_selection_area.dart';
import '../../models/note_model.dart';
import '../../providers/notes_provider.dart';
import '../../providers/settings_provider.dart';
import '../../l10n/app_localizations.dart';
import '../../services/ai_service.dart';
import 'note_edit_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFolder = 'all';
  bool _showSearch = false;
  
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final notesProvider = context.watch<NotesProvider>();
    final settingsProvider = context.watch<SettingsProvider>();
    final notes = notesProvider.notes;
    
    return Scaffold(
      appBar: AppBar(
        title: _showSearch
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: l10n?.searchNotes ?? 'Search notes...',
                  border: InputBorder.none,
                ),
                onChanged: notesProvider.searchNotes,
              )
            : Text(l10n?.freeNote ?? 'Free Note'),
        actions: [
          IconButton(
            icon: Icon(_showSearch ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                _showSearch = !_showSearch;
                if (!_showSearch) {
                  _searchController.clear();
                  notesProvider.searchNotes('');
                }
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.sort),
            onPressed: () => _showSortDialog(context),
          ),
          IconButton(
            icon: Icon(
              settingsProvider.themeMode == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: settingsProvider.toggleTheme,
          ),
        ],
      ),
      drawer: _buildDrawer(context, l10n, notesProvider),
      body: notes.isEmpty
          ? _buildEmptyState(context, l10n)
          : _buildNotesList(context, notes, l10n),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _createNewNote(context),
        child: const Icon(Icons.add),
      ),
    );
  }
  
  Widget _buildDrawer(BuildContext context, AppLocalizations? l10n, NotesProvider provider) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  Icons.note,
                  color: Theme.of(context).colorScheme.onPrimary,
                  size: 48,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n?.freeNote ?? 'Free Note',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.folder),
            title: Text(l10n?.allNotes ?? 'All Notes'),
            selected: _selectedFolder == 'all',
            onTap: () {
              setState(() => _selectedFolder = 'all');
              provider.filterByFolder('all');
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.star),
            title: Text(l10n?.favorites ?? 'Favorites'),
            selected: _selectedFolder == 'favorites',
            onTap: () {
              setState(() => _selectedFolder = 'favorites');
              provider.filterByFolder('favorites');
              Navigator.pop(context);
            },
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              l10n?.folders ?? 'Folders',
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          ...provider.getFolders().map((folder) => ListTile(
            leading: const Icon(Icons.folder_outlined),
            title: Text(folder),
            selected: _selectedFolder == folder,
            onTap: () {
              setState(() => _selectedFolder = folder);
              provider.filterByFolder(folder);
              Navigator.pop(context);
            },
          )),
        ],
      ),
    );
  }
  
  Widget _buildEmptyState(BuildContext context, AppLocalizations? l10n) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.note_add,
            size: 80,
            color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            l10n?.noNotesYet ?? 'No notes yet',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            l10n?.tapToCreate ?? 'Tap + to create your first note',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.outline,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildNotesList(BuildContext context, List<Note> notes, AppLocalizations? l10n) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final note = notes[index];
        return _buildNoteCard(context, note, l10n);
      },
    );
  }
  
  Widget _buildNoteCard(BuildContext context, Note note, AppLocalizations? l10n) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _openNote(context, note),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      note.title.isEmpty ? (l10n?.untitled ?? 'Untitled') : note.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (note.isFavorite)
                    const Icon(Icons.star, color: Colors.amber, size: 20),
                  if (note.isSynced)
                    const Icon(Icons.cloud_done, color: Colors.green, size: 16),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                note.content,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 14,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatDate(note.updatedAt),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                  const Spacer(),
                  if (note.tags.isNotEmpty)
                    Wrap(
                      spacing: 4,
                      children: note.tags.take(3).map((tag) => Chip(
                        label: Text(
                          tag,
                          style: const TextStyle(fontSize: 10),
                        ),
                        padding: EdgeInsets.zero,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      )).toList(),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  void _showSortDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        final l10n = AppLocalizations.of(context);
        return AlertDialog(
          title: Text(l10n?.sortBy ?? 'Sort by'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<String>(
                title: Text(l10n?.lastModified ?? 'Last Modified'),
                value: 'updatedAt',
                groupValue: context.read<NotesProvider>().sortBy,
                onChanged: (value) {
                  context.read<NotesProvider>().setSortBy(value!);
                  Navigator.pop(context);
                },
              ),
              RadioListTile<String>(
                title: Text(l10n?.createdDate ?? 'Created Date'),
                value: 'createdAt',
                groupValue: context.read<NotesProvider>().sortBy,
                onChanged: (value) {
                  context.read<NotesProvider>().setSortBy(value!);
                  Navigator.pop(context);
                },
              ),
              RadioListTile<String>(
                title: Text(l10n?.title ?? 'Title'),
                value: 'title',
                groupValue: context.read<NotesProvider>().sortBy,
                onChanged: (value) {
                  context.read<NotesProvider>().setSortBy(value!);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
  
  void _createNewNote(BuildContext context) async {
    final notesProvider = context.read<NotesProvider>();
    final note = await notesProvider.createNote(
      title: '',
      content: '',
    );
    
    if (mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => NoteEditScreen(note: note),
        ),
      );
    }
  }
  
  void _openNote(BuildContext context, Note note) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NoteEditScreen(note: note),
      ),
    );
  }
  
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    
    if (diff.inDays == 0) {
      if (diff.inHours == 0) {
        return '${diff.inMinutes}m ago';
      }
      return '${diff.inHours}h ago';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}d ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
  
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
