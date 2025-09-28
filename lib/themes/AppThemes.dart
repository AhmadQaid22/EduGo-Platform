import 'package:flutter/material.dart';

class AppThemes {
  ThemeData darkTheme = ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      colorScheme: ColorScheme.dark(
          surface: const Color(0xFF000000),
          primary: Color(0xff1a1a1a),
          secondary: Color(0xff333333))

      // scaffoldBackgroundColor: Colors.
      );
  ThemeData lightheme = ThemeData(
      brightness: Brightness.light,
      colorScheme: ColorScheme.light(
        surface: const Color.fromRGBO(238, 238, 238, 1),
        primary: Colors.white,
        primaryFixed: Colors.black,
        secondaryFixed: Colors.grey,
      ));
}
