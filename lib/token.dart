/// Clase que representa un token reconocido por el analizador léxico
class Token {
  /// El lexema (texto) del token
  final String lexeme;

  /// La categoría del token (ej: "IDENTIFICADOR", "NUMERO_ENTERO", etc.)
  final String category;

  /// La posición del token en el código fuente
  final Position position;

  Token({
    required this.lexeme,
    required this.category,
    required this.position,
  });

  @override
  String toString() {
    return 'Token(lexeme: "$lexeme", category: $category, position: ${position.line}:${position.column})';
  }
}

/// Clase que representa la posición de un token en el código fuente
class Position {
  /// Número de línea (empezando en 1)
  final int line;

  /// Número de columna (empezando en 1)
  final int column;

  Position({required this.line, required this.column});

  @override
  String toString() {
    return '$line:$column';
  }
}

/// Clase que representa el resultado del análisis léxico
class AnalysisResult {
  /// Lista de tokens reconocidos
  final List<Token> tokens;

  /// Lista de errores encontrados
  final List<String> errors;

  AnalysisResult({
    required this.tokens,
    required this.errors,
  });
}
