import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF9A72FD), // главный акцентный цвет
    onPrimary: Colors.white, // цвет иконок/текста поверх primary
    secondary: Color(0xFF00BFA5), // вторичный акцент
    onSecondary: Colors.black,
    surface: Color(0xFF0B0D10), // основная поверхность (фон скaffold)
    onSurface: Color(0xFFE6EEF3), // текст/иконки на поверхности
    error: Color(0xFFFF5370),
    onError: Colors.black,
    surfaceContainerLowest: Color(0xFF0F1113),
    surfaceContainerLow: Color(0xFF121316),
    surfaceContainer: Color(0xFF161718),
    surfaceContainerHigh: Color(0xFF1B1C1E),
    surfaceContainerHighest: Color(0xFF1F2022),
    outline: Color(0xFF394148),
    shadow: Colors.black,
    inverseSurface: Color(0xFFEFF3F6),
    onInverseSurface: Color(0xFF0B0D10),
    inversePrimary: Color(0xFFD9C6FF),
  );

  // Минимальная ThemeData для тёмной темы
  static final ThemeData darkTheme = ThemeData(
    colorScheme: darkColorScheme,
    useMaterial3: true,
    scaffoldBackgroundColor: darkColorScheme.surface,
    // AppBar
    appBarTheme: AppBarTheme(
      backgroundColor: darkColorScheme.primary,
      foregroundColor: darkColorScheme.onPrimary,
      elevation: 1,
      centerTitle: true,
    ),
    // Card
    cardTheme: CardThemeData(
      color: darkColorScheme.surfaceContainer,
      elevation: 2,
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    // Dialogs
    dialogTheme: DialogThemeData(
      backgroundColor: darkColorScheme.surfaceContainerHighest,
      titleTextStyle: TextStyle(
        color: darkColorScheme.onSurface,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      contentTextStyle: TextStyle(color: darkColorScheme.onSurface),
    ),
    // Кнопки
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: darkColorScheme.primary,
        foregroundColor: darkColorScheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: darkColorScheme.primary),
    ),
    // Поля ввода
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkColorScheme.surfaceContainer,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      hintStyle: TextStyle(color: darkColorScheme.onSurface.withAlpha(0x99)),
    ),
    // Иконки и тексты
    iconTheme: IconThemeData(color: darkColorScheme.onSurface),
    textTheme: Typography.whiteMountainView,
    // Темы переключателей/чекбоксов/радио (примитивно)
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return darkColorScheme.primary;
        }
        return darkColorScheme.onSurface;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return darkColorScheme.primary;
        }
        return darkColorScheme.onSurface.withAlpha(0x24);
      }),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return darkColorScheme.primary;
        }
        return darkColorScheme.onSurface;
      }),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return darkColorScheme.primary;
        }
        return darkColorScheme.onSurface;
      }),
    ),
    // Разделители
    dividerColor: darkColorScheme.onSurface.withAlpha(0x1E),
  );
}
