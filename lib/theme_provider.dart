import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  // Default colors
  Color _backgroundColor = Colors.black;
  Color _textColor = Colors.white;

  Color get backgroundColor => _backgroundColor;
  Color get textColor => _textColor;

  ThemeProvider() {
    _loadFromPrefs();
  }

  void setBackgroundColor(Color color) {
    _backgroundColor = color;
    notifyListeners();
    _saveToPrefs();
  }

  void setTextColor(Color color) {
    _textColor = color;
    notifyListeners();
    _saveToPrefs();
  }

  // Load saved colors from SharedPreferences
  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final bg = prefs.getInt('bgColor');
    final txt = prefs.getInt('txtColor');
    if (bg != null) _backgroundColor = Color(bg);
    if (txt != null) _textColor = Color(txt);
    notifyListeners();
  }

  // Save current colors to SharedPreferences
  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('bgColor', _backgroundColor.value);
    await prefs.setInt('txtColor', _textColor.value);
  }
}
