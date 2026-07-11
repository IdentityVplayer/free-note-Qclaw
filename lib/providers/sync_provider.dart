import 'package:flutter/material.dart';
import 'package:github/github.dart';
import '../models/note_model.dart';

class SyncProvider extends ChangeNotifier {
  bool _isSyncing = false;
  double _syncProgress = 0;
  String _syncStatus = '';
  String? _lastSyncTime;
  String? _error;
  
  bool get isSyncing => _isSyncing;
  double get syncProgress => _syncProgress;
  String get syncStatus => _syncStatus;
  String? get lastSyncTime => _lastSyncTime;
  String? get error => _error;
  
  GitHub? _github;
  
  // Initialize GitHub Client
  void initGitHub(String token) {
    _github = GitHub(auth: Authentication.withToken(token));
  }
  
  // Sync Notes to GitHub
  Future<bool> syncToGitHub({
    required String token,
    required String username,
    required String repo,
    required String branch,
    required List<Note> notes,
  }) async {
    if (_isSyncing) return false;
    
    _isSyncing = true;
    _error = null;
    _syncProgress = 0;
    notifyListeners();
    
    try {
      initGitHub(token);
      
      _syncStatus = 'Preparing sync...';
      notifyListeners();
      
      final slug = RepositorySlug(username, repo);
      final repository = _github!.repositories;
      
      // Check if repo exists
      try {
        await repository.getRepository(slug);
      } catch (e) {
        // Create repo if doesn't exist
        _syncStatus = 'Creating repository...';
        notifyListeners();
        await repository.createRepository(CreateRepository(repo));
      }
      
      // Sync each note
      for (var i = 0; i < notes.length; i++) {
        final note = notes[i];
        _syncStatus = 'Syncing: ${note.title}';
        _syncProgress = (i + 1) / notes.length;
        notifyListeners();
        
        final filePath = 'notes/${note.id}.md';
        final content = '''---
id: ${note.id}
title: ${note.title}
createdAt: ${note.createdAt.toIso8601String()}
updatedAt: ${note.updatedAt.toIso8601String()}
tags: ${note.tags.join(', ')}
folder: ${note.folder}
favorite: ${note.isFavorite}
---

${note.content}''';
        
        try {
          // Check if file exists
          final file = await _github!.repositories.getContents(
            slug,
            filePath,
            ref: branch,
          );
          
          final sha = file.file.sha;
          if (sha != null && sha.isNotEmpty) {
            // Update existing file
            await _github!.repositories.updateFile(
              slug,
              UpdateFile(
                filePath,
                'Update: ${note.title}',
                content,
                sha,
                branch: branch,
              ),
            );
          }
        } catch (e) {
          // Create new file
          await _github!.repositories.createFile(
            slug,
            CreateFile(
              filePath,
              'Create: ${note.title}',
              content,
              branch: branch,
            ),
          );
        }
        
        note.isSynced = true;
        note.remotePath = filePath;
      }
      
      _lastSyncTime = DateTime.now().toString();
      _syncStatus = 'Sync completed!';
      _syncProgress = 1.0;
      notifyListeners();
      
      return true;
    } catch (e) {
      _error = e.toString();
      _syncStatus = 'Sync failed: $e';
      notifyListeners();
      return false;
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }
  
  // Sync Notes from GitHub
  Future<List<Note>> syncFromGitHub({
    required String token,
    required String username,
    required String repo,
    required String branch,
  }) async {
    if (_isSyncing) return [];
    
    _isSyncing = true;
    _error = null;
    _syncProgress = 0;
    notifyListeners();
    
    try {
      initGitHub(token);
      
      final slug = RepositorySlug(username, repo);
      _syncStatus = 'Fetching notes...';
      notifyListeners();
      
      // Get all files in notes directory
      final contents = await _github!.repositories.getContents(
        slug,
        'notes',
        ref: branch,
      );
      
      final notes = <Note>[];
      final tree = contents.tree;
      
      if (tree == null || tree.isEmpty) {
        _lastSyncTime = DateTime.now().toString();
        _syncStatus = 'No notes found';
        _syncProgress = 1.0;
        notifyListeners();
        return notes;
      }
      
      for (var i = 0; i < tree.length; i++) {
        final file = tree[i];
        if (file.type != 'file') continue;
        final fileName = file.name ?? '';
        if (!fileName.endsWith('.md')) continue;
        
        _syncStatus = 'Downloading: $fileName';
        _syncProgress = (i + 1) / tree.length;
        notifyListeners();
        
        final filePath = file.path ?? '';
        if (filePath.isEmpty) continue;
        
        final content = await _github!.repositories.getContents(
          slug,
          filePath,
          ref: branch,
        );
        
        final text = content.file.decodedContent ?? '';
        if (text.isEmpty) continue;
        
        final note = _parseNoteFromMarkdown(text);
        if (note != null) {
          notes.add(note);
        }
      }
      
      _lastSyncTime = DateTime.now().toString();
      _syncStatus = 'Download completed!';
      _syncProgress = 1.0;
      notifyListeners();
      
      return notes;
    } catch (e) {
      _error = e.toString();
      _syncStatus = 'Download failed: $e';
      notifyListeners();
      return [];
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }
  
  Note? _parseNoteFromMarkdown(String markdown) {
    try {
      final frontMatterStart = markdown.indexOf('---');
      if (frontMatterStart == -1) return null;
      
      final frontMatterEnd = markdown.indexOf('---', frontMatterStart + 3);
      if (frontMatterEnd == -1) return null;
      
      final frontMatter = markdown.substring(frontMatterStart + 3, frontMatterEnd).trim();
      final content = markdown.substring(frontMatterEnd + 3).trim();
      
      String? id, title, createdAt, updatedAt, folder;
      List<String> tags = [];
      bool isFavorite = false;
      
      for (var line in frontMatter.split('\n')) {
        final colonIndex = line.indexOf(':');
        if (colonIndex == -1) continue;
        
        final key = line.substring(0, colonIndex).trim();
        var value = line.substring(colonIndex + 1).trim();
        
        switch (key) {
          case 'id':
            id = value;
          case 'title':
            title = value;
          case 'createdAt':
            createdAt = value;
          case 'updatedAt':
            updatedAt = value;
          case 'tags':
            tags = value.split(',').map((t) => t.trim()).where((t) => t.isNotEmpty).toList();
          case 'folder':
            folder = value;
          case 'favorite':
            isFavorite = value.toLowerCase() == 'true';
        }
      }
      
      if (id == null || title == null) return null;
      
      return Note(
        id: id,
        title: title,
        content: content,
        createdAt: createdAt != null ? DateTime.parse(createdAt) : DateTime.now(),
        updatedAt: updatedAt != null ? DateTime.parse(updatedAt) : DateTime.now(),
        tags: tags,
        folder: folder ?? 'default',
        isFavorite: isFavorite,
        isSynced: true,
      );
    } catch (e) {
      return null;
    }
  }
  
  // Pull notes from GitHub
  Future<List<Note>> pullFromGitHub({
    required String token,
    required String username,
    required String repo,
    required String branch,
  }) async {
    return syncFromGitHub(
      token: token,
      username: username,
      repo: repo,
      branch: branch,
    );
  }
  
  // Reset sync status
  void reset() {
    _isSyncing = false;
    _syncProgress = 0;
    _syncStatus = '';
    _error = null;
    notifyListeners();
  }
}
