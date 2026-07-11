import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../../../models/note_model.dart';
import '../../../providers/notes_provider.dart';
import '../../../providers/settings_provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../../services/ai_service.dart';
import '../../../core/theme/app_theme.dart';

class NoteEditScreen extends StatefulWidget {
  final Note note;
  
  const NoteEditScreen({super.key, required this.note});

  @override
  State<NoteEditScreen> createState() => _NoteEditScreenState();
}

class _NoteEditScreenState extends State<NoteEditScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late TextEditingController _tagController;
  bool _showPreview = false;
  bool _hasChanges = false;
  
  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note.title);
    _contentController = TextEditingController(text: widget.note.content);
    _tagController = TextEditingController(text: widget.note.tags.join(', '));
    
    _titleController.addListener(_markChanged);
    _contentController.addListener(_markChanged);
    _tagController.addListener(_markChanged);
  }
  
  void _markChanged() {
    if (!_hasChanges) {
      setState(() => _hasChanges = true);
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = context.watch<SettingsProvider>();
    
    return PopScope(
      canPop: !_hasChanges,
      onPopInvoked: (didPop) {
        if (!didPop) {
          _saveNote(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.note.title.isEmpty ? (l10n?.untitled ?? 'Untitled') : widget.note.title),
          actions: [
            IconButton(
              icon: Icon(_showPreview ? Icons.edit : Icons.visibility),
              onPressed: () {
                setState(() => _showPreview = !_showPreview);
              },
            ),
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert),
              onSelected: (value) => _handleMenuAction(value, context),
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'ai_complete',
                  child: ListTile(
                    leading: const Icon(Icons.auto_awesome),
                    title: Text(l10n?.aiComplete ?? 'AI Complete'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                PopupMenuItem(
                  value: 'ai_improve',
                  child: ListTile(
                    leading: const Icon(Icons.auto_fix_high),
                    title: Text(l10n?.aiImprove ?? 'AI Improve'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                PopupMenuItem(
                  value: 'ai_summarize',
                  child: ListTile(
                    leading: const Icon(Icons.summarize),
                    title: Text(l10n?.aiSummarize ?? 'AI Summarize'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                const PopupMenuDivider(),
                PopupMenuItem(
                  value: 'favorite',
                  child: ListTile(
                    leading: Icon(
                      widget.note.isFavorite ? Icons.star : Icons.star_border,
                    ),
                    title: Text(widget.note.isFavorite ? (l10n?.removeFavorite ?? 'Remove Favorite') : (l10n?.addFavorite ?? 'Add Favorite')),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                PopupMenuItem(
                  value: 'tags',
                  child: ListTile(
                    leading: const Icon(Icons.label),
                    title: Text(l10n?.editTags ?? 'Edit Tags'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                const PopupMenuDivider(),
                PopupMenuItem(
                  value: 'delete',
                  child: ListTile(
                    leading: const Icon(Icons.delete, color: Colors.red),
                    title: Text(l10n?.delete ?? 'Delete', style: const TextStyle(color: Colors.red)),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ],
        ),
        body: _showPreview
            ? _buildPreview(context)
            : _buildEditor(context, settings),
        floatingActionButton: settings.markdownPreview
            ? FloatingActionButton.small(
                onPressed: () {
                  setState(() => _showPreview = !_showPreview);
                },
                child: Icon(_showPreview ? Icons.edit : Icons.visibility),
              )
            : null,
      ),
    );
  }
  
  Widget _buildEditor(BuildContext context, SettingsProvider settings) {
    final l10n = AppLocalizations.of(context);
    
    return Column(
      children: [
        // Title Field
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _titleController,
            style: Theme.of(context).textTheme.headlineSmall,
            decoration: InputDecoration(
              hintText: l10n?.title ?? 'Title',
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ),
        
        // Markdown Toolbar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              _buildToolbarButton('**B**', () => _insertMarkdown('**', '**')),
              _buildToolbarButton('*I*', () => _insertMarkdown('*', '*')),
              _buildToolbarButton('# H', () => _insertMarkdown('# ', '')),
              _buildToolbarButton('- List', () => _insertMarkdown('- ', '')),
              _buildToolbarButton('> Quote', () => _insertMarkdown('> ', '')),
              _buildToolbarButton('[Link]', () => _insertMarkdown('[', '](url)')),
              _buildToolbarButton('`Code`', () => _insertMarkdown('`', '`')),
              _buildToolbarButton('```Block```', () => _insertMarkdown('```\n', '\n```')),
            ],
          ),
        ),
        
        const Divider(),
        
        // Content Field
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _contentController,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                hintText: l10n?.startWriting ?? 'Start writing...',
                border: InputBorder.none,
              ),
              style: TextStyle(
                fontSize: settings.fontSize == 'small'
                    ? 14
                    : settings.fontSize == 'large'
                        ? 18
                        : 16,
                fontFamily: 'RobotoMono',
              ),
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildToolbarButton(String label, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
  
  Widget _buildPreview(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _titleController.text.isEmpty ? 'Untitled' : _titleController.text,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const Divider(height: 32),
          MarkdownBody(
            data: _contentController.text,
            selectable: true,
            onTapLink: (text, href, title) {
              // Handle link tap
            },
          ),
        ],
      ),
    );
  }
  
  void _insertMarkdown(String prefix, String suffix) {
    final text = _contentController.text;
    final selection = _contentController.selection;
    final start = selection.start;
    final end = selection.end;
    
    String newText;
    if (start == end) {
      // No selection, insert at cursor
      newText = text.substring(0, start) + prefix + 'text' + suffix + text.substring(start);
    } else {
      // Has selection, wrap selected text
      final selectedText = text.substring(start, end);
      newText = text.substring(0, start) + prefix + selectedText + suffix + text.substring(end);
    }
    
    _contentController.text = newText;
    _contentController.selection = TextSelection.collapsed(offset: start + prefix.length);
  }
  
  void _handleMenuAction(String action, BuildContext context) {
    switch (action) {
      case 'ai_complete':
        _aiComplete(context);
        break;
      case 'ai_improve':
        _aiImprove(context);
        break;
      case 'ai_summarize':
        _aiSummarize(context);
        break;
      case 'favorite':
        _toggleFavorite(context);
        break;
      case 'tags':
        _showTagsDialog(context);
        break;
      case 'delete':
        _confirmDelete(context);
        break;
    }
  }
  
  Future<void> _aiComplete(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final settings = context.read<SettingsProvider>();
    
    if (settings.aiApiKey.isEmpty) {
      _showError(context, l10n?.aiApiKeyRequired ?? 'Please configure AI API key in settings');
      return;
    }
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );
    
    try {
      final ai = AIService();
      ai.configure(apiKey: settings.aiApiKey, model: settings.aiModel);
      
      final completion = await ai.completeText(_contentController.text);
      
      if (mounted) {
        Navigator.pop(context);
        setState(() {
          _contentController.text += '\n\n$completion';
        });
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context);
        _showError(context, e.toString());
      }
    }
  }
  
  Future<void> _aiImprove(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final settings = context.read<SettingsProvider>();
    
    if (settings.aiApiKey.isEmpty) {
      _showError(context, l10n?.aiApiKeyRequired ?? 'Please configure AI API key in settings');
      return;
    }
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );
    
    try {
      final ai = AIService();
      ai.configure(apiKey: settings.aiApiKey, model: settings.aiModel);
      
      final improved = await ai.improveText(_contentController.text);
      
      if (mounted) {
        Navigator.pop(context);
        setState(() {
          _contentController.text = improved;
        });
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context);
        _showError(context, e.toString());
      }
    }
  }
  
  Future<void> _aiSummarize(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final settings = context.read<SettingsProvider>();
    
    if (settings.aiApiKey.isEmpty) {
      _showError(context, l10n?.aiApiKeyRequired ?? 'Please configure AI API key in settings');
      return;
    }
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );
    
    try {
      final ai = AIService();
      ai.configure(apiKey: settings.aiApiKey, model: settings.aiModel);
      
      final summary = await ai.summarizeText(_contentController.text);
      
      if (mounted) {
        Navigator.pop(context);
        setState(() {
          _contentController.text = '## Summary\n\n$summary\n\n---\n\n${_contentController.text}';
        });
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context);
        _showError(context, e.toString());
      }
    }
  }
  
  void _toggleFavorite(BuildContext context) async {
    await context.read<NotesProvider>().toggleFavorite(widget.note.id);
    setState(() {});
  }
  
  void _showTagsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        final l10n = AppLocalizations.of(context);
        return AlertDialog(
          title: Text(l10n?.editTags ?? 'Edit Tags'),
          content: TextField(
            controller: _tagController,
            decoration: InputDecoration(
              hintText: l10n?.enterTags ?? 'Enter tags (comma separated)',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n?.cancel ?? 'Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(l10n?.save ?? 'Save'),
            ),
          ],
        );
      },
    );
  }
  
  void _confirmDelete(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.deleteNote ?? 'Delete Note'),
        content: Text(l10n?.deleteConfirm ?? 'Are you sure you want to delete this note?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n?.cancel ?? 'Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await context.read<NotesProvider>().deleteNote(widget.note.id);
              if (mounted) {
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: Text(l10n?.delete ?? 'Delete'),
          ),
        ],
      ),
    );
  }
  
  void _saveNote(BuildContext context) async {
    widget.note.title = _titleController.text;
    widget.note.content = _contentController.text;
    widget.note.tags = _tagController.text
        .split(',')
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toList();
    
    await context.read<NotesProvider>().updateNote(widget.note);
  }
  
  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }
  
  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _tagController.dispose();
    super.dispose();
  }
}
