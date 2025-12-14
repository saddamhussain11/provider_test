import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  var _thememode = ThemeMode.light;
  ThemeMode get themmode => _thememode;

  void themechange(themeMode) {
    _thememode = themeMode;
    notifyListeners();
  }
}
