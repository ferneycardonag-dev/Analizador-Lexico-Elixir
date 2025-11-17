import 'package:flutter/material.dart';
import 'package:analizador_lexico_elixir/theme/app_theme.dart';
import 'package:analizador_lexico_elixir/screens/main_screen.dart';
import 'package:analizador_lexico_elixir/constants/app_constants.dart';

/// Punto de entrada principal de la aplicación
/// Analizador Léxico para el lenguaje de programación Elixir
void main() {
  runApp(const MyApp());
}

/// Widget raíz de la aplicación Flutter
/// Configura el tema y la pantalla principal del analizador léxico
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainScreen(),
    );
  }
}
