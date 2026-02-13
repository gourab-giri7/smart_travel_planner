import 'package:flutter/material.dart';

class theme {
  static const ColorScheme Light = ColorScheme(
    brightness: Brightness.light,
    primary: Color.fromARGB(255, 238, 238, 238),
    onPrimary: Colors.blue,
    secondary: Colors.black,
    onSecondary: Color(0xFFF4CC0A),
    error: Colors.red,
    onError: Colors.red,
    surface: Colors.white,
    onSurface: Colors.black,
  );
  static ThemeData lightTheme = ThemeData(
    colorScheme: Light,
    scaffoldBackgroundColor: Light.primary,
    appBarTheme: AppBarTheme(
      backgroundColor: Light.primary,
      foregroundColor: Light.secondary,
    ),
    // textTheme: TextTheme(bodySmall: TextStyle(color: Light.onPrimary)),
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: Colors.green.withOpacity(0.5), // Custom highlight color
    ),
  );
}
