import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../../models/note_model.dart';
import '../../core/constants/app_constants.dart';

class NotesProvider extends ChangeNotifier {
  List<Note> _notes = [];
  List<Note> _filteredNotes = [];
  String _searchQuery = '';
  String _selectedFolder = 'all';
  String _sortBy = 'updatedAt'; // updatedAt, createdAt, title
  bool _sortAscending = false;
  
  List<Note> get notes => _filteredNotes.isEmpty && _searchQuery.isEmpty ? _notes : _filteredNotes;
  List<Note> get allNotes => _notes;
  String get searchQuery => _searchQuery;
  String get selectedFolder => _selectedFolder;
  String get sortBy => _sortBy;
  
  NotesProvider() {
    _loadNotes();
  }
  
  Future<void> _loadNotes() async {
    final box = Hive.box<Note>(AppConstants.notesBox);
    _notes = box.values.toList();
    _sortNotes();
    notifyListeners();
  }
  
  // Create Note
  Future<Note> createNote({
    required String title,
    required String content,
    List<String> tags = const [],
    String folder = 'default',
  }) async {
    final note = Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      content: content,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      tags: tags,
      folder: folder,
    );
    
    final box = Hive.box<Note>(AppConstants.notesBox);
    await box.put(note.id, note);
    _notes.insert(0, note);
    _sortNotes();
    notifyListeners();
    
    return note;
  }
  
  // Update Note
  Future<void> updateNote(Note note) async {
    note.updatedAt = DateTime.now();
    note.isSynced = false;
    
    final box = Hive.box<Note>(AppConstants.notesBox);
    await box.put(note.id, note);
    
    final index = _notes.indexWhere((n) => n.id == note.id);
    if (index != -1) {
      _notes[index] = note;
    }
    _sortNotes();
    notifyListeners();
  }
  
  // Delete Note
  Future<void> deleteNote(String id) async {
    final box = Hive.box<Note>(AppConstants.notesBox);
    await box.delete(id);
    _notes.removeWhere((note) => note.id == id);
    _sortNotes();
    notifyListeners();
  }
  
  // Toggle Favorite
  Future<void> toggleFavorite(String id) async {
    final index = _notes.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notes[index].isFavorite = !_notes[index].isFavorite;
      await updateNote(_notes[index]);
    }
  }
  
  // Search Notes
  void searchNotes(String query) {
    _searchQuery = query.toLowerCase();
    if (_searchQuery.isEmpty) {
      _filteredNotes = [];
    } else {
      _filteredNotes = _notes.where((note) {
        return note.title.toLowerCase().contains(_searchQuery) ||
               note.content.toLowerCase().contains(_searchQuery) ||
               note.tags.any((tag) => tag.toLowerCase().contains(_searchQuery));
      }).toList();
    }
    notifyListeners();
  }
  
  // Filter by Folder
  void filterByFolder(String folder) {
    _selectedFolder = folder;
    if (folder == 'all') {
      _filteredNotes = [];
    } else if (folder == 'favorites') {
      _filteredNotes = _notes.where((n) => n.isFavorite).toList();
    } else {
      _filteredNotes = _notes.where((n) => n.folder == folder).toList();
    }
    notifyListeners();
  }
  
  // Sort Notes
  void _sortNotes() {
    _notes.sort((a, b) {
      int result = 0;
      switch (_sortBy) {
        case 'updatedAt':
          result = b.updatedAt.compareTo(a.updatedAt);
          break;
        case 'createdAt':
          result = b.createdAt.compareTo(a.createdAt);
          break;
        case 'title':
          result = a.title.toLowerCase().compareTo(b.title.toLowerCase());
          break;
      }
      return _sortAscending ? -result : result;
    });
  }
  
  void setSortBy(String sortBy) {
    _sortBy = sortBy;
    _sortNotes();
    notifyListeners();
  }
  
  void toggleSortOrder() {
    _sortAscending = !_sortAscending;
    _sortNotes();
    notifyListeners();
  }
  
  // Get Folders
  List<String> getFolders() {
    final folders = <String>{'default'};
    for (final note in _notes) {
      folders.add(note.folder);
    }
    return folders.toList();
  }
  
  // Get Tags
  List<String> getTags() {
    final tags = <String>{};
    for (final note in _notes) {
      tags.addAll(note.tags);
    }
    return tags.toList();
  }
}
