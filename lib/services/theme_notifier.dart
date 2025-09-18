import 'package:flutter/material.dart';
import 'storage_service.dart';

class ThemeNotifier extends ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  ThemeNotifier() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    _isDarkMode = await StorageService.getBool("isDarkMode") ?? false;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
    await StorageService.setBool("isDarkMode", _isDarkMode);
  }
}