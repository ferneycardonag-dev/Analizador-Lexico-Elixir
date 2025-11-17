import 'package:flutter/material.dart';
import 'package:analizador_lexico_elixir/constants/app_constants.dart';

/// Configuración del tema de la aplicación
class AppTheme {
  /// Color semilla principal (púrpura profundo)
  static const Color seedColor = Color(0xFF6A1B9A);

  /// Tema claro de la aplicación
  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: Brightness.light,
      ),
      useMaterial3: true,
      cardTheme: CardThemeData(
        elevation: AppConstants.themeCardElevation,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(AppConstants.themeCardBorderRadius),
        ),
      ),
    );
  }
}
