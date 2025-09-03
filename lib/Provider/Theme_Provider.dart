import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:statemanegprd/Theme/Light_Theme.dart';

class ThemeProvider with ChangeNotifier
{
  ThemeMode _themeMode=ThemeMode.light;

  ThemeMode get myThemeData=>_themeMode;

  bool get isDarkMode=>_themeMode==ThemeMode.dark;

  void ToogleTheme(){

    _themeMode= _themeMode ==ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

  }


}