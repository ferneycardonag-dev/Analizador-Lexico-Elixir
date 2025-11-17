import 'package:flutter/material.dart';

/// Clase centralizada de constantes de la aplicación
/// Contiene todos los valores constantes utilizados en la aplicación
class AppConstants {
  // Constructor privado para evitar instanciación
  AppConstants._();

  // ============================================================================
  // STRINGS - Títulos y Labels
  // ============================================================================
  static const String appTitle = 'Analizador Léxico Elixir';
  static const String analyzerTitle = 'Analizador Léxico Elixir';
  static const String documentationTitle = 'Documentación';
  static const String codeElixirLabel = 'Código Elixir';
  static const String tokensFoundLabel = 'Tokens encontrados';
  static const String lexemeColumn = 'Lexema';
  static const String categoryColumn = 'Categoría';
  static const String positionColumn = 'Posición';
  static const String clearAllTooltip = 'Limpiar todo';
  static const String analyzeButton = 'Analizar Léxicamente';
  static const String analyzingButton = 'Analizando...';

  // ============================================================================
  // STRINGS - Mensajes
  // ============================================================================
  static const String emptyCodeMessage =
      'Por favor, ingresa código para analizar';
  static const String noTokensMessage = 'No hay tokens para mostrar';
  static const String noTokensSubMessage =
      'Escribe código y presiona "Analizar Léxicamente"';
  static const String analysisSuccessPrefix = 'Análisis completado:';
  static const String tokensFoundSuffix = 'tokens encontrados';
  static const String analysisWithErrorsPrefix = 'Análisis completado con';
  static const String errorsSuffix = 'error(es)';
  static const String errorsFoundLabel = 'Errores encontrados';
  static const String noResultsMessage = 'No se encontraron resultados';
  static const String tryOtherTermsMessage =
      'Intenta con otros términos de búsqueda';
  static const String searchPlaceholder = 'Buscar en documentación...';
  static const String codeHint =
      'Escribe tu código Elixir aquí...\n\nEjemplo:\ndefmodule Calculadora do\n  def suma(a, b) do\n    a + b\n  end\nend';
  // ============================================================================
  // STRINGS - Mensajes de Error
  // ============================================================================
  static const String errorUnclosedString =
      'Cadena de caracteres sin cerrar en posición';
  static const String errorUnclosedBlockComment =
      'Comentario de bloque sin cerrar en posición';
  static const String errorLongIdentifier =
      'Identificador muy largo (más de 15 caracteres) en posición';
  static const String errorUnrecognizedToken = 'Token no reconocido:';
  static const String errorAtPosition = 'en posición';

  // ============================================================================
  // STRINGS - Categorías de Filtros
  // ============================================================================
  static const String filterAll = 'Todos';
  static const String filterNumbers = 'Números';
  static const String filterIdentifiers = 'Identificadores';
  static const String filterReservedWords = 'Palabras Reservadas';
  static const String filterOperators = 'Operadores';
  static const String filterSymbols = 'Símbolos';
  static const String filterStrings = 'Cadenas';
  static const String filterComments = 'Comentarios';
  static const String filterErrors = 'Errores';

  // ============================================================================
  // STRINGS - Secciones de Documentación
  // ============================================================================
  static const String regexSectionTitle = 'Expresión Regular';
  static const String examplesSectionTitle = 'Ejemplos';

  // ============================================================================
  // COLORS - Colores de Categorías
  // ============================================================================
  static const Color categoryReservedWordBg =
      Color(0xFFE1BEE7); // purple.shade100
  static const Color categoryReservedWordText =
      Color(0xFF4A148C); // purple.shade900
  static const Color categoryNumberBg = Color(0xFFBBDEFB); // blue.shade100
  static const Color categoryNumberText = Color(0xFF0D47A1); // blue.shade900
  static const Color categoryStringBg = Color(0xFFC8E6C9); // green.shade100
  static const Color categoryStringText = Color(0xFF1B5E20); // green.shade900
  static const Color categoryBooleanBg = Color(0xFFFFE082); // amber.shade200
  static const Color categoryBooleanText = Color(0xFFE65100); // orange.shade900
  static const Color categoryNilBg = Color(0xFFB0BEC5); // blueGrey.shade200
  static const Color categoryNilText = Color(0xFF263238); // blueGrey.shade900
  static const Color categoryOperatorBg = Color(0xFFFFE0B2); // orange.shade100
  static const Color categoryOperatorText =
      Color(0xFFE65100); // orange.shade900
  static const Color categoryIdentifierBg = Color(0xFFB2DFDB); // teal.shade100
  static const Color categoryIdentifierText =
      Color(0xFF004D40); // teal.shade900
  static const Color categoryCommentBg = Color(0xFFEEEEEE); // grey.shade200
  static const Color categoryCommentText = Color(0xFF616161); // grey.shade700

  // ============================================================================
  // COLORS - Colores de UI
  // ============================================================================
  static const Color backgroundColor = Color(0xFFFAFAFA); // grey.shade50
  static const Color errorBackgroundColor = Color(0xFFFFEBEE); // red.shade50
  static const Color errorBorderColor = Color(0xFFEF9A9A); // red.shade300
  static const Color errorTextColor = Color(0xFFB71C1C); // red.shade900
  static const Color greyLight = Color(0xFFF5F5F5); // grey.shade100
  static const Color greyMedium = Color(0xFFE0E0E0); // grey.shade300
  static const Color greyDark = Color(0xFF757575); // grey.shade600
  static const Color greyDarker = Color(0xFF9E9E9E); // grey.shade500
  static const Color greyText = Color(0xFF424242); // grey.shade800
  static const Color greyIcon = Color(0xFFBDBDBD); // grey.shade400
  static const Color white = Colors.white;

  // ============================================================================
  // COLORS - Colores de SnackBar
  // ============================================================================
  static const Color snackBarWarning = Color(0xFFFF9800); // orange
  static const Color snackBarSuccess = Color(0xFF4CAF50); // green

  // ============================================================================
  // COLORS - Colores de Secciones
  // ============================================================================
  static const Color regexSectionColor = Color(0xFF2196F3); // blue
  static const Color examplesSectionColor = Color(0xFF4CAF50); // green

  // ============================================================================
  // SIZES - Tamaños de Fuente
  // ============================================================================
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 13.0;
  static const double fontSizeNormal = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 18.0;
  static const double fontSizeXXLarge = 20.0;
  static const double fontSizeTitle = 28.0;

  // ============================================================================
  // SIZES - Espaciado y Padding
  // ============================================================================
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 12.0;
  static const double paddingNormal = 16.0;
  static const double paddingLarge = 20.0;
  static const double spacingSmall = 8.0;
  static const double spacingMedium = 12.0;
  static const double spacingNormal = 16.0;
  static const double spacingLarge = 20.0;

  // ============================================================================
  // SIZES - Dimensiones de Componentes
  // ============================================================================
  static const double iconSizeSmall = 20.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 28.0;
  static const double iconSizeXLarge = 64.0;
  static const double buttonHeight = 56.0;
  static const double filterChipHeight = 40.0;
  static const double borderRadiusSmall = 6.0;
  static const double borderRadiusMedium = 8.0;
  static const double borderRadiusLarge = 12.0;
  static const double borderRadiusChip = 20.0;
  static const double borderWidth = 2.0;
  static const double elevationSmall = 2.0;
  static const double elevationMedium = 3.0;
  static const double elevationLarge = 4.0;

  // ============================================================================
  // SIZES - Tabla
  // ============================================================================
  static const double dataRowMinHeight = 48.0;
  static const double dataRowMaxHeight = 72.0;
  static const double columnSpacing = 20.0;
  static const double lexemeColumnWidth = 0.35;
  static const double categoryColumnWidth = 0.40;
  static const double positionColumnWidth = 0.25;

  // ============================================================================
  // DURATION - Duraciones
  // ============================================================================
  static const Duration snackBarDuration = Duration(seconds: 2);
  static const Duration animationDuration = Duration(milliseconds: 300);

  // ============================================================================
  // ICONS - Iconos de la Aplicación
  // ============================================================================
  static const IconData iconCode = Icons.code;
  static const IconData iconMenuBook = Icons.menu_book;
  static const IconData iconEditNote = Icons.edit_note;
  static const IconData iconAnalytics = Icons.analytics;
  static const IconData iconClearAll = Icons.clear_all;
  static const IconData iconErrorOutline = Icons.error_outline;
  static const IconData iconTableChart = Icons.table_chart;
  static const IconData iconCodeOff = Icons.code_off;
  static const IconData iconSearch = Icons.search;
  static const IconData iconClear = Icons.clear;
  static const IconData iconSearchOff = Icons.search_off;
  static const IconData iconFunctions = Icons.functions;
  static const IconData iconInfo = Icons.info;
  static const IconData iconNumbers = Icons.numbers;
  static const IconData iconLabel = Icons.label;
  static const IconData iconBookmark = Icons.bookmark;
  static const IconData iconCalculate = Icons.calculate;
  static const IconData iconTextFields = Icons.text_fields;
  static const IconData iconComment = Icons.comment;
  static const IconData iconError = Icons.error;
  static const IconData iconMoreHoriz = Icons.more_horiz;

  // ============================================================================
  // STRINGS - Navegación
  // ============================================================================
  static const String navAnalyzer = 'Analizador';
  static const String navDocumentation = 'Documentación';

  // ============================================================================
  // STRINGS - Categorías de Tokens
  // ============================================================================
  static const String categoryReservedWord = 'PALABRA_RESERVADA';
  static const String categoryNumberInteger = 'NUMERO_ENTERO';
  static const String categoryNumberDecimal = 'NUMERO_DECIMAL';
  static const String categoryIdentifier = 'IDENTIFICADOR';
  static const String categoryString = 'CADENA_CARACTERES';
  static const String categoryCharList = 'LISTA_CARACTERES';
  static const String categoryAtom = 'ATOMO';
  static const String categoryModuleName = 'NOMBRE_MODULO';
  static const String categorySigil = 'SIGILO';
  static const String categoryBoolean = 'BOOLEANO';
  static const String categoryNil = 'NIL';
  static const String categoryControlFlow = 'CONTROL_FLUJO';
  static const String categoryDefinition = 'DEFINICION';
  static const String categoryIteration = 'ITERACION';
  static const String categoryErrorHandling = 'MANEJO_ERRORES';
  static const String categoryModuleDirective = 'DIRECTIVA_MODULO';
  static const String categoryComment = 'COMENTARIO';
  static const String categoryCommentLine = 'COMENTARIO_LINEA';
  static const String categoryCommentBlock = 'COMENTARIO_BLOQUE';
  static const String categoryOperator = 'OPERADOR';
  static const String categoryOperatorArithmetic = 'OPERADOR_ARITMETICO';
  static const String categoryOperatorComparison = 'OPERADOR_COMPARACION';
  static const String categoryOperatorLogical = 'OPERADOR_LOGICO';
  static const String categoryOperatorAssignment = 'OPERADOR_ASIGNACION';
  static const String categoryOperatorIncrementDecrement =
      'OPERADOR_INCREMENTO_DECREMENTO';
  static const String categoryOperatorSpecial = 'OPERADOR_ESPECIAL';
  static const String categoryParenthesis = 'PARENTESIS';
  static const String categoryParenthesisOpen = 'PARENTESIS_APERTURA';
  static const String categoryParenthesisClose = 'PARENTESIS_CIERRE';
  static const String categoryBrace = 'LLAVE';
  static const String categoryBraceOpen = 'LLAVE_APERTURA';
  static const String categoryBraceClose = 'LLAVE_CIERRE';
  static const String categoryTerminal = 'TERMINAL';
  static const String categorySeparator = 'SEPARADOR';
  static const String categoryError = 'ERROR';

  // ============================================================================
  // STRINGS - Filtros de Documentación
  // ============================================================================
  static const String filterOperator = 'Operador';
  static const String filterParenthesis = 'Paréntesis';
  static const String filterBrace = 'Llave';
  static const String filterTerminal = 'Terminal';
  static const String filterSeparator = 'Separador';
  static const String filterError = 'Error';

  // ============================================================================
  // STRINGS - Tipografía
  // ============================================================================
  static const String fontFamilyMonospace = 'monospace';
  static const double textHeight = 1.5;

  // ============================================================================
  // SIZES - Tema
  // ============================================================================
  static const double themeCardElevation = 2.0;
  static const double themeCardBorderRadius = 12.0;
  static const double appBarElevation = 0.0;

  // ============================================================================
  // LISTAS - Categorías de Filtros
  // ============================================================================
  static const List<String> filterCategories = [
    filterAll,
    filterNumbers,
    filterIdentifiers,
    filterReservedWords,
    filterOperators,
    filterSymbols,
    filterStrings,
    filterComments,
    filterErrors,
  ];
}
