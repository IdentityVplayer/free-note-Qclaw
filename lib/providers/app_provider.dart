import 'package:flutter/material.dart';

class AppProvider extends ChangeNotifier {
  bool _isLoading = false;
  String _loadingMessage = '';
  int _currentIndex = 0;
  
  bool get isLoading => _isLoading;
  String get loadingMessage => _loadingMessage;
  int get currentIndex => _currentIndex;
  
  void setLoading(bool loading, {String message = ''}) {
    _isLoading = loading;
    _loadingMessage = message;
    notifyListeners();
  }
  
  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }
}
