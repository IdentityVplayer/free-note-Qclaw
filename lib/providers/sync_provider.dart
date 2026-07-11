import 'package:flutter/material.dart';
import 'package:github/github.dart';
import 'package:dio/dio.dart';
import '../models/note_model.dart';
import '../providers/settings_provider.dart';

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
      
      final repository = _github!.repositories;
      
      // Check if repo exists
      try {
        await repository.getRepository(username, repo);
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
            RepositorySlug(username, repo),
            filePath,
            ref: branch,
          );
          
          // Update existing file
          await _github!.repositories.updateFile(
            RepositorySlug(username, repo),
            filePath,
            UpdateFile(
              content,
              'Update: ${note.title}',
              file.file.sha,
              branch: branch,
            ),
          );
        } catch (e) {
          // Create new file
          await _github!.repositories.createFile(
            RepositorySlug(username, repo),
            filePath,
            CreateFile(
              content,
              'Create: ${note.title}',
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
      _syncStatus = 'Sync failed: $_error';
      notifyListeners();
      return false;
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }
  
  // Pull Notes from GitHub
  Future<List<Note>> pullFromGitHub({
    required String token,
    required String username,
    required String repo,
    required String branch,
  }) async {
    _isSyncing = true;
    _error = null;
    _syncProgress = 0;
    _syncStatus = 'Fetching notes from GitHub...';
    notifyListeners();
    
    try {
      initGitHub(token);
      
      final contents = await _github!.repositories.getContents(
        RepositorySlug(username, repo),
        'notes',
        ref: branch,
      );
      
      final notes = <Note>[];
      
      if (contents.isDirectory) {
        for (var i = 0; i < contents.tree.length; i++) {
          final item = contents.tree[i];
          if (item.name.endsWith('.md')) {
            _syncStatus = 'Downloading: ${item.name}';
            _syncProgress = (i + 1) / contents.tree.length;
            notifyListeners();
            
            final file = await _github!.repositories.getContents(
              RepositorySlug(username, repo),
              item.path,
              ref: branch,
            );
            
            if (!file.isDirectory) {
              final content = file.file.decodedContent;
              final note = _parseNoteFromMarkdown(content);
              if (note != null) {
                note.remotePath = item.path;
                note.isSynced = true;
                notes.add(note);
              }
            }
          }
        }
      }
      
      _lastSyncTime = DateTime.now().toString();
      _syncStatus = 'Pull completed!';
      _syncProgress = 1.0;
      notifyListeners();
      
      return notes;
    } catch (e) {
      _error = e.toString();
      _syncStatus = 'Pull failed: $_error';
      notifyListeners();
      return [];
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }
  
  // Parse Note from Markdown
  Note? _parseNoteFromMarkdown(String content) {
    try {
      // Simple front matter parsing
      final parts = content.split('---');
      if (parts.length < 3) return null;
      
      final frontMatter = parts[1].trim();
      final body = parts.sublist(2).join('---').trim();
      
      final metadata = <String, String>{};
      for (final line in frontMatter.split('\n')) {
        final colonIndex = line.indexOf(':');
        if (colonIndex > 0) {
          final key = line.substring(0, colonIndex).trim();
          final value = line.substring(colonIndex + 1).trim();
          metadata[key] = value;
        }
      }
      
      return Note(
        id: metadata['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
        title: metadata['title'] ?? 'Untitled',
        content: body,
        createdAt: DateTime.parse(metadata['createdAt']!),
        updatedAt: DateTime.parse(metadata['updatedAt']!),
        tags: metadata['tags']?.split(',').map((t) => t.trim()).toList() ?? [],
        folder: metadata['folder'] ?? 'default',
        isFavorite: metadata['favorite'] == 'true',
      );
    } catch (e) {
      return null;
    }
  }
  
  // Create Repository
  Future<bool> createRepository({
    required String token,
    required String repoName,
  }) async {
    try {
      initGitHub(token);
      await _github!.repositories.createRepository(CreateRepository(repoName));
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }
  
  // Get Repository Info
  Future<Map<String, dynamic>?> getRepositoryInfo({
    required String token,
    required String username,
    required String repo,
  }) async {
    try {
      initGitHub(token);
      final repository = await _github!.repositories.getRepository(username, repo);
      return {
        'name': repository.name,
        'description': repository.description,
        'stars': repository.stargazersCount,
        'forks': repository.forksCount,
        'updatedAt': repository.updatedAt,
        'url': repository.htmlUrl,
      };
    } catch (e) {
      return null;
    }
  }
}
