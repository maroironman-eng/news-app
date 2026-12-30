import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData light = ThemeData(
    colorSchemeSeed: Colors.blue,
    brightness: Brightness.light,
    useMaterial3: true,
  );

  static final ThemeData dark = ThemeData(
    colorSchemeSeed: Colors.blue,
    brightness: Brightness.dark,
    useMaterial3: true,
  );
}