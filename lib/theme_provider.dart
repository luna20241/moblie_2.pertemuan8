import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  String _username = "";
  String get username => _username;

  static const String _themeKey = 'theme_key';
  static const String _nameKey = 'user_name';

  ThemeProvider() {
    _loadTheme();
    loadUserName();
  }

  void _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_themeKey) ?? false;

    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void toggleTheme(bool isOn) async {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_themeKey, isOn);
  }

  /// SIMPAN NAMA
  void saveUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    _username = name;
    await prefs.setString(_nameKey, name);
    notifyListeners();
  }

  /// LOAD NAMA
  void loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    _username = prefs.getString(_nameKey) ?? "";
    notifyListeners();
  }
}