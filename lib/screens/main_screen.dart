import 'package:flutter/material.dart';
import 'package:analizador_lexico_elixir/screens/lexical_analyzer_screen.dart';
import 'package:analizador_lexico_elixir/screens/documentation_screen.dart';
import 'package:analizador_lexico_elixir/constants/app_constants.dart';

/// Pantalla principal con navegación por tabs
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          LexicalAnalyzerScreen(),
          DocumentationScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(AppConstants.iconCode),
            label: AppConstants.navAnalyzer,
          ),
          NavigationDestination(
            icon: Icon(AppConstants.iconMenuBook),
            label: AppConstants.navDocumentation,
          ),
        ],
      ),
    );
  }
}

