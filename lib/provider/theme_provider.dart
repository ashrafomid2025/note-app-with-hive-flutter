import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:note_app_with_hive/themes/dark_mode.dart';
import 'package:note_app_with_hive/themes/light_mode.dart';

class ThemeProvider extends ChangeNotifier {
  // initially light mode
  ThemeData _themeData = lightMode;

  ThemeData get themeData => _themeData;

  //  is dark
  bool get isDark => _themeData == darkMode;
  // setter

  set themeData(themedata) {
    _themeData = themedata;
    notifyListeners();
  }

  void ToggleTheme() {
    if (_themeData == lightMode) {
      _themeData = darkMode;
      notifyListeners();
    } else {
      _themeData = lightMode;
      notifyListeners();
    }
  }
}
