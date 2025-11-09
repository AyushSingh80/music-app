import 'package:flutter/material.dart';
import 'package:spotifyclone/core/theme/app_pallete.dart';

class AppTheme {
  static OutlineInputBorder _border(Color color) =>  OutlineInputBorder(
        borderSide: BorderSide(color: Pallete.gradient2, width: 3),
        borderRadius: BorderRadius.circular(10),
      );
  static final darkThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: Pallete.backgroundColor,
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.all(27),
      focusedBorder: _border(Pallete.gradient2),
      enabledBorder: _border(Pallete.borderColor)
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Pallete.backgroundColor
    )
  );
}
