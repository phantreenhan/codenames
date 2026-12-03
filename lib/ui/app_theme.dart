import 'package:flutter/material.dart';

const _lightColors = ColorScheme.light(
  primary: Color(0xffb63f2b),
  surface: Color(0xfffffdfa),
  onSurface: Color(0xff272320),
  onSurfaceVariant: Color(0xff625952),
  outline: Color(0xffded7cf),
  surfaceContainerHigh: Color(0xfffffdfa),
  secondaryContainer: Color(0xfffbe1d8),
  onSecondaryContainer: Color(0xff5c2921),
  inverseSurface: Color(0xff343941),
  onInverseSurface: Color(0xfff4f0e8),
  error: Color(0xffa83035),
);

const _darkColors = ColorScheme.dark(
  primary: Color(0xffff8568),
  onPrimary: Color(0xff241510),
  surface: Color(0xff1c1f23),
  onSurface: Color(0xfff4f0e8),
  onSurfaceVariant: Color(0xffa6a9ae),
  outline: Color(0xff30343a),
  surfaceContainerHigh: Color(0xff25292e),
  secondaryContainer: Color(0xff383238),
  onSecondaryContainer: Color(0xfff4f0e8),
  inverseSurface: Color(0xff343941),
  onInverseSurface: Color(0xfff4f0e8),
);

ThemeData buildAppTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final colors = dark ? _darkColors : _lightColors;
  final background = dark ? const Color(0xff121417) : const Color(0xfff5f2ed);
  const buttonShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(9)),
  );
  return ThemeData(
    colorScheme: colors,
    fontFamily: 'Roboto',
    scaffoldBackgroundColor: background,
    textTheme: TextTheme(
      bodyMedium: TextStyle(fontSize: 14, color: colors.onSurface),
      bodyLarge: TextStyle(fontSize: 16, color: colors.onSurface),
      titleMedium: TextStyle(
        color: colors.onSurface,
        fontSize: 17,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: TextStyle(
        color: colors.onSurface,
        fontSize: 21,
        fontWeight: FontWeight.w700,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colors.onSurface,
        side: BorderSide(color: colors.outline),
        shape: buttonShape,
        minimumSize: const Size(0, 42),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: buttonShape,
        minimumSize: const Size(0, 45),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: background,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(9)),
    ),
  );
}
