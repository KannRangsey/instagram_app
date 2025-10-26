import 'package:flutter/material.dart';

class ThemProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  void toggleTheme(bool isDrak) {
    _themeMode = isDrak ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
