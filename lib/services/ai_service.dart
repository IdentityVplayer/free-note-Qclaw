import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class AIService {
  static final AIService _instance = AIService._internal();
  factory AIService() => _instance;
  AIService._internal();
  
  String _apiKey = '';
  String _baseUrl = 'https://api.openai.com/v1';
  String _model = 'gpt-3.5-turbo';
  int _maxTokens = 2000;
  double _temperature = 0.7;
  
  void configure({
    required String apiKey,
    String? baseUrl,
    String? model,
    int? maxTokens,
    double? temperature,
  }) {
    _apiKey = apiKey;
    if (baseUrl != null) _baseUrl = baseUrl;
    if (model != null) _model = model;
    if (maxTokens != null) _maxTokens = maxTokens;
    if (temperature != null) _temperature = temperature;
  }
  
  // Chat Completion
  Future<String> chat({
    required String prompt,
    String? systemPrompt,
    List<Map<String, String>>? history,
  }) async {
    if (_apiKey.isEmpty) {
      throw Exception('API key not configured');
    }
    
    final messages = <Map<String, String>>[];
    
    if (systemPrompt != null) {
      messages.add({'role': 'system', 'content': systemPrompt});
    }
    
    if (history != null) {
      messages.addAll(history);
    }
    
    messages.add({'role': 'user', 'content': prompt});
    
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': _model,
          'messages': messages,
          'max_tokens': _maxTokens,
          'temperature': _temperature,
        }),
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'];
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error['error']['message'] ?? 'Unknown error');
      }
    } catch (e) {
      rethrow;
    }
  }
  
  // Complete Text
  Future<String> completeText(String text) async {
    return chat(
      prompt: text,
      systemPrompt: 'You are a helpful writing assistant. Continue the text naturally.',
    );
  }
  
  // Improve Text
  Future<String> improveText(String text) async {
    return chat(
      prompt: 'Improve the following text, making it clearer and more professional:\n\n$text',
      systemPrompt: 'You are an expert editor. Improve the text while preserving its meaning and tone.',
    );
  }
  
  // Summarize Text
  Future<String> summarizeText(String text) async {
    return chat(
      prompt: 'Summarize the following text concisely:\n\n$text',
      systemPrompt: 'You are a summarization expert. Provide clear, concise summaries.',
    );
  }
  
  // Generate Ideas
  Future<String> generateIdeas(String topic) async {
    return chat(
      prompt: 'Generate creative ideas related to: $topic',
      systemPrompt: 'You are a creative assistant. Generate innovative and practical ideas.',
    );
  }
  
  // Answer Question
  Future<String> answerQuestion(String question, {String? context}) async {
    String prompt = question;
    if (context != null) {
      prompt = 'Context:\n$context\n\nQuestion: $question';
    }
    
    return chat(
      prompt: prompt,
      systemPrompt: 'You are a knowledgeable assistant. Provide accurate and helpful answers.',
    );
  }
  
  // Translate Text
  Future<String> translateText(String text, String targetLanguage) async {
    return chat(
      prompt: 'Translate the following text to $targetLanguage:\n\n$text',
      systemPrompt: 'You are a professional translator. Provide accurate translations.',
    );
  }
  
  // Fix Grammar
  Future<String> fixGrammar(String text) async {
    return chat(
      prompt: 'Fix grammar and spelling errors in the following text:\n\n$text',
      systemPrompt: 'You are a grammar expert. Correct errors while preserving meaning.',
    );
  }
  
  // Change Tone
  Future<String> changeTone(String text, String tone) async {
    return chat(
      prompt: 'Change the tone of the following text to be more $tone:\n\n$text',
      systemPrompt: 'You are a writing expert skilled in adjusting tone and style.',
    );
  }
  
  // Generate Outline
  Future<String> generateOutline(String topic) async {
    return chat(
      prompt: 'Create a detailed outline for: $topic',
      systemPrompt: 'You are an expert at creating well-structured outlines for various types of content.',
    );
  }
}
