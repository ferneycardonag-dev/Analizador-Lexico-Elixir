import 'package:analizador_lexico_elixir/token.dart';
import 'package:analizador_lexico_elixir/constants/app_constants.dart';

/// Analizador léxico para el lenguaje de programación Elixir
///
/// Esta clase implementa un analizador léxico completo que reconoce tokens
/// mediante autómatas finitos deterministas (AFD). El análisis se realiza
/// carácter por carácter usando estructuras de control (ciclos y condicionales),
/// sin hacer uso de expresiones regulares del lenguaje de programación.
///
/// El analizador reconoce los siguientes tipos de tokens:
/// - Números enteros y decimales
/// - Identificadores (máximo 15 caracteres) y nombres de módulos (empiezan con mayúscula)
/// - Palabras reservadas de Elixir (after, and, catch, do, else, end, false, fn, in, nil, not, or, rescue, true, when, xor)
/// - Operadores (aritméticos, comparación, lógicos, asignación, especiales)
/// - Paréntesis y llaves (apertura y cierre)
/// - Terminal (;) y separador (,)
/// - Cadenas de caracteres (comillas dobles) y listas de caracteres (comillas simples)
/// - Átomos (empiezan con :)
/// - Sigilos (~r, ~s, ~w, etc.)
/// - Comentarios de línea (#) y de bloque (/* */)
///
/// Errores detectados:
/// - Cadenas de caracteres sin cerrar
/// - Comentarios de bloque sin cerrar
/// - Identificadores que exceden 15 caracteres
/// - Tokens no reconocidos
class LexicalAnalyzer {
  /// Conjunto de palabras reservadas del lenguaje Elixir
  ///
  /// Contiene más de 8 palabras reservadas como se requiere en el proyecto.
  /// Estas palabras tienen significado especial en el lenguaje y no pueden
  /// ser usadas como identificadores.
  static const Set<String> reservedWords = {
    'def',
    'defmodule',
    'defp',
    'defmacro',
    'case',
    'cond',
    'if',
    'unless',
    'do',
    'end',
    'when',
    'else',
    'after',
    'in',
    'true',
    'false',
    'nil',
    'fn',
    'import',
    'require',
    'alias',
    'use',
    'with',
    'for',
    'try',
    'catch',
    'rescue',
    'and',
    'or',
    'not',
    'xor',
  };

  /// Analiza el código fuente carácter por carácter y retorna los tokens reconocidos
  /// junto con los errores léxicos encontrados.
  ///
  /// El método implementa el autómata finito determinista principal que:
  /// 1. Ignora espacios en blanco
  /// 2. Intenta reconocer cada tipo de token en orden de prioridad
  /// 3. Mantiene el seguimiento de la posición (línea y columna)
  /// 4. Recolecta errores léxicos encontrados
  ///
  /// [sourceCode] El código fuente a analizar
  ///
  /// Retorna un [AnalysisResult] que contiene:
  /// - Lista de tokens reconocidos con su lexema, categoría y posición
  /// - Lista de errores léxicos encontrados (si los hay)
  AnalysisResult analyze(String sourceCode) {
    final tokens = <Token>[];
    final errors = <String>[];

    int line = 1;
    int column = 1;
    int i = 0;

    while (i < sourceCode.length) {
      // Saltar espacios en blanco
      if (_isWhitespace(sourceCode[i])) {
        if (sourceCode[i] == '\n') {
          line++;
          column = 1;
        } else {
          column++;
        }
        i++;
        continue;
      }

      // Intentar reconocer cada tipo de token
      Token? token;

      // Comentarios de línea (empiezan con #)
      if (sourceCode[i] == '#') {
        final result = _recognizeLineComment(sourceCode, i, line, column);
        if (result.token != null) {
          token = result.token;
          i = result.newIndex;
          column = result.newColumn;
        } else if (result.error != null) {
          errors.add(result.error!);
          i = result.newIndex;
          column = result.newColumn;
        }
      }
      // Comentarios de bloque (empiezan con /*)
      else if (i < sourceCode.length - 1 &&
          sourceCode[i] == '/' &&
          sourceCode[i + 1] == '*') {
        final result = _recognizeBlockComment(sourceCode, i, line, column);
        if (result.token != null) {
          token = result.token;
          i = result.newIndex;
          column = result.newColumn;
          line = result.newLine ?? line;
        } else if (result.error != null) {
          errors.add(result.error!);
          i = result.newIndex;
          column = result.newColumn;
          line = result.newLine ?? line;
        }
      }
      // Cadenas de caracteres (empiezan con ")
      else if (sourceCode[i] == '"') {
        final result = _recognizeString(sourceCode, i, line, column);
        if (result.token != null) {
          token = result.token;
          i = result.newIndex;
          column = result.newColumn;
        } else if (result.error != null) {
          errors.add(result.error!);
          i = result.newIndex;
          column = result.newColumn;
        }
      }
      // Listas de caracteres (empiezan con ') - diferentes de strings
      else if (sourceCode[i] == "'") {
        final result = _recognizeCharList(sourceCode, i, line, column);
        if (result.token != null) {
          token = result.token;
          i = result.newIndex;
          column = result.newColumn;
        } else if (result.error != null) {
          errors.add(result.error!);
          i = result.newIndex;
          column = result.newColumn;
        }
      }
      // Átomos (empiezan con :)
      else if (sourceCode[i] == ':') {
        final result = _recognizeAtom(sourceCode, i, line, column);
        if (result.token != null) {
          token = result.token;
          i = result.newIndex;
          column = result.newColumn;
        }
      }
      // Sigilos (empiezan con ~)
      else if (sourceCode[i] == '~') {
        final result = _recognizeSigil(sourceCode, i, line, column);
        if (result.token != null) {
          token = result.token;
          i = result.newIndex;
          column = result.newColumn;
        }
      }
      // Números (enteros o decimales)
      else if (_isDigit(sourceCode[i])) {
        final result = _recognizeNumber(sourceCode, i, line, column);
        if (result.token != null) {
          token = result.token;
          i = result.newIndex;
          column = result.newColumn;
        }
      }
      // Identificadores y palabras reservadas (letras minúsculas o _)
      else if ((_isLetter(sourceCode[i]) && _isLowerCase(sourceCode[i])) ||
          sourceCode[i] == '_') {
        final result = _recognizeIdentifier(sourceCode, i, line, column);
        if (result.token != null) {
          token = result.token;
          i = result.newIndex;
          column = result.newColumn;
        } else if (result.error != null) {
          errors.add(result.error!);
          // Avanzar el índice incluso cuando hay error para evitar procesar el mismo carácter
          i = result.newIndex;
          column = result.newColumn;
        }
      }
      // Nombres de módulos (empiezan con letra mayúscula)
      else if (_isLetter(sourceCode[i]) && _isUpperCase(sourceCode[i])) {
        final result = _recognizeModuleName(sourceCode, i, line, column);
        if (result.token != null) {
          token = result.token;
          i = result.newIndex;
          column = result.newColumn;
        }
      }
      // Operadores y símbolos
      else {
        final result = _recognizeOperatorOrSymbol(sourceCode, i, line, column);
        if (result.token != null) {
          token = result.token;
          i = result.newIndex;
          column = result.newColumn;
        } else if (result.error != null) {
          errors.add(result.error!);
          i = result.newIndex;
          column = result.newColumn;
        }
      }

      if (token != null) {
        tokens.add(token);
      } else if (i < sourceCode.length) {
        // Token no reconocido
        errors.add(
            '${AppConstants.errorUnrecognizedToken} "${sourceCode[i]}" ${AppConstants.errorAtPosition} $line:$column');
        i++;
        column++;
      }
    }

    return AnalysisResult(tokens: tokens, errors: errors);
  }

  /// Reconoce un comentario de línea que comienza con '#' y termina al final de la línea.
  ///
  /// Autómata finito determinista:
  /// - Estado inicial: Lee el carácter '#'
  /// - Transición: Lee todos los caracteres hasta encontrar '\n' o fin de archivo
  /// - Estado de aceptación: Retorna el token COMENTARIO_LINEA
  ///
  /// [code] El código fuente completo
  /// [start] Índice donde comienza el comentario
  /// [line] Número de línea actual
  /// [column] Número de columna actual
  ///
  /// Retorna un [_TokenResult] con el token reconocido o null si hay error
  _TokenResult _recognizeLineComment(
      String code, int start, int line, int column) {
    int i = start;
    final buffer = StringBuffer();

    // Estado inicial: leemos #
    buffer.write(code[i]);
    i++;

    // Leemos hasta el final de la línea
    while (i < code.length && code[i] != '\n') {
      buffer.write(code[i]);
      i++;
    }

    return _TokenResult(
      token: Token(
        lexeme: buffer.toString(),
        category: AppConstants.categoryCommentLine,
        position: Position(line: line, column: column),
      ),
      newIndex: i,
      newColumn: column + buffer.length,
    );
  }

  /// Reconoce un comentario de bloque que comienza con '/*' y termina con '*/'.
  ///
  /// Autómata finito determinista:
  /// - Estado inicial: Lee los caracteres '/*'
  /// - Transición: Lee todos los caracteres hasta encontrar '*/'
  /// - Estado de aceptación: Retorna el token COMENTARIO_BLOQUE
  /// - Estado de error: Si llega al fin de archivo sin encontrar '*/', retorna error
  ///
  /// Maneja correctamente saltos de línea dentro del comentario.
  ///
  /// [code] El código fuente completo
  /// [start] Índice donde comienza el comentario
  /// [line] Número de línea actual
  /// [column] Número de columna actual
  ///
  /// Retorna un [_TokenResult] con el token reconocido o error si no se cierra
  _TokenResult _recognizeBlockComment(
      String code, int start, int line, int column) {
    int i = start;
    final buffer = StringBuffer();
    int currentLine = line;
    int currentColumn = column;

    // Estado inicial: leemos /*
    buffer.write(code[i]);
    buffer.write(code[i + 1]);
    i += 2;
    currentColumn += 2;

    // Leemos hasta encontrar */
    while (i < code.length) {
      if (code[i] == '\n') {
        currentLine++;
        currentColumn = 1;
      } else {
        currentColumn++;
      }

      if (i < code.length - 1 && code[i] == '*' && code[i + 1] == '/') {
        buffer.write(code[i]);
        buffer.write(code[i + 1]);
        i += 2;
        currentColumn += 2;
        return _TokenResult(
          token: Token(
            lexeme: buffer.toString(),
            category: AppConstants.categoryCommentBlock,
            position: Position(line: line, column: column),
          ),
          newIndex: i,
          newColumn: currentColumn,
          newLine: currentLine,
        );
      }

      buffer.write(code[i]);
      i++;
    }

    // Comentario sin cerrar
    return _TokenResult(
      error: '${AppConstants.errorUnclosedBlockComment} $line:$column',
      newIndex: i,
      newColumn: currentColumn,
      newLine: currentLine,
    );
  }

  /// Reconoce una cadena de caracteres delimitada por comillas dobles.
  ///
  /// Autómata finito determinista:
  /// - Estado inicial: Lee el carácter '"'
  /// - Transición: Lee caracteres considerando secuencias de escape (\)
  /// - Estado de aceptación: Cuando encuentra '"' de cierre
  /// - Estado de error: Si encuentra '\n' o fin de archivo antes de cerrar
  ///
  /// Soporta caracteres de escape: cualquier carácter después de '\' se incluye
  /// en la cadena sin interpretación especial.
  ///
  /// [code] El código fuente completo
  /// [start] Índice donde comienza la cadena
  /// [line] Número de línea actual
  /// [column] Número de columna actual
  ///
  /// Retorna un [_TokenResult] con el token CADENA_CARACTERES o error si no se cierra
  _TokenResult _recognizeString(String code, int start, int line, int column) {
    int i = start;
    final buffer = StringBuffer();
    int currentColumn = column;

    // Estado inicial: leemos "
    buffer.write(code[i]);
    i++;
    currentColumn++;

    // Leemos hasta encontrar " (considerando escape)
    while (i < code.length) {
      if (code[i] == '\\') {
        // Carácter de escape
        buffer.write(code[i]);
        i++;
        currentColumn++;
        if (i < code.length) {
          buffer.write(code[i]);
          i++;
          currentColumn++;
        }
      } else if (code[i] == '"') {
        // Fin de cadena
        buffer.write(code[i]);
        i++;
        currentColumn++;
        return _TokenResult(
          token: Token(
            lexeme: buffer.toString(),
            category: AppConstants.categoryString,
            position: Position(line: line, column: column),
          ),
          newIndex: i,
          newColumn: currentColumn,
        );
      } else if (code[i] == '\n') {
        // Cadena sin cerrar (salto de línea antes de cerrar)
        return _TokenResult(
          error: '${AppConstants.errorUnclosedString} $line:$column',
          newIndex: i,
          newColumn: currentColumn,
        );
      } else {
        buffer.write(code[i]);
        i++;
        currentColumn++;
      }
    }

    // Cadena sin cerrar (fin de archivo)
    return _TokenResult(
      error: 'Cadena de caracteres sin cerrar en posición $line:$column',
      newIndex: i,
      newColumn: currentColumn,
    );
  }

  /// Reconoce un número entero o decimal.
  ///
  /// Autómata finito determinista:
  /// - Estado inicial: Lee dígitos consecutivos
  /// - Transición opcional: Si encuentra '.' seguido de dígitos, lee parte decimal
  /// - Estado de aceptación: Retorna NUMERO_ENTERO o NUMERO_DECIMAL según corresponda
  ///
  /// Formato reconocido:
  /// - Enteros: secuencia de uno o más dígitos (ej: 42, 100)
  /// - Decimales: dígitos + '.' + dígitos (ej: 3.14, 0.5)
  ///
  /// [code] El código fuente completo
  /// [start] Índice donde comienza el número
  /// [line] Número de línea actual
  /// [column] Número de columna actual
  ///
  /// Retorna un [_TokenResult] con el token NUMERO_ENTERO o NUMERO_DECIMAL
  _TokenResult _recognizeNumber(String code, int start, int line, int column) {
    int i = start;
    final buffer = StringBuffer();
    bool hasDecimal = false;

    // Leemos dígitos iniciales
    while (i < code.length && _isDigit(code[i])) {
      buffer.write(code[i]);
      i++;
    }

    // Verificamos si hay punto decimal
    if (i < code.length &&
        code[i] == '.' &&
        i + 1 < code.length &&
        _isDigit(code[i + 1])) {
      hasDecimal = true;
      buffer.write(code[i]);
      i++;

      // Leemos dígitos después del punto
      while (i < code.length && _isDigit(code[i])) {
        buffer.write(code[i]);
        i++;
      }
    }

    return _TokenResult(
      token: Token(
        lexeme: buffer.toString(),
        category: hasDecimal
            ? AppConstants.categoryNumberDecimal
            : AppConstants.categoryNumberInteger,
        position: Position(line: line, column: column),
      ),
      newIndex: i,
      newColumn: column + buffer.length,
    );
  }

  /// Reconoce un identificador o palabra reservada.
  ///
  /// Autómata finito determinista:
  /// - Estado inicial: Lee una letra o guion bajo '_'
  /// - Transición: Lee letras, dígitos o guiones bajos (máximo 15 caracteres totales)
  /// - Estado de aceptación: Retorna IDENTIFICADOR o PALABRA_RESERVADA según corresponda
  /// - Estado de error: Si excede 15 caracteres, retorna error
  ///
  /// Reglas:
  /// - Debe comenzar con letra o '_'
  /// - Puede contener letras, dígitos y '_'
  /// - Máximo 15 caracteres totales
  /// - Si coincide con una palabra reservada, se clasifica como PALABRA_RESERVADA
  ///
  /// [code] El código fuente completo
  /// [start] Índice donde comienza el identificador
  /// [line] Número de línea actual
  /// [column] Número de columna actual
  ///
  /// Retorna un [_TokenResult] con el token reconocido o error si excede el límite
  _TokenResult _recognizeIdentifier(
      String code, int start, int line, int column) {
    int i = start;
    final buffer = StringBuffer();

    // Leemos el primer carácter (letra o _)
    buffer.write(code[i]);
    i++;

    // Leemos letras, dígitos y guiones bajos (máximo 15 caracteres totales)
    while (i < code.length &&
        (_isLetter(code[i]) || _isDigit(code[i]) || code[i] == '_') &&
        buffer.length < 15) {
      buffer.write(code[i]);
      i++;
    }

    // Si excede 15 caracteres, consumimos todos los caracteres restantes del identificador
    // para evitar que se reporten como tokens no reconocidos
    if (i < code.length &&
        (_isLetter(code[i]) || _isDigit(code[i]) || code[i] == '_')) {
      // Consumimos todos los caracteres válidos restantes del identificador
      while (i < code.length &&
          (_isLetter(code[i]) || _isDigit(code[i]) || code[i] == '_')) {
        buffer.write(code[i]);
        i++;
      }
      return _TokenResult(
        error: '${AppConstants.errorLongIdentifier} $line:$column',
        newIndex: i,
        newColumn: column + buffer.length,
      );
    }

    final lexeme = buffer.toString();

    // Categorizar según el tipo específico de palabra reservada
    // Algunas palabras reservadas tienen funciones adicionales (operadores, literales, control de flujo, etc.)
    String category;
    if (lexeme == 'true' || lexeme == 'false') {
      // true y false son literales booleanos Y palabras reservadas
      category =
          '${AppConstants.categoryBoolean} (${AppConstants.categoryReservedWord})';
    } else if (lexeme == 'nil') {
      // nil es un literal especial Y palabra reservada
      category =
          '${AppConstants.categoryNil} (${AppConstants.categoryReservedWord})';
    } else if (lexeme == 'and' ||
        lexeme == 'or' ||
        lexeme == 'not' ||
        lexeme == 'xor') {
      // and, or, not, xor son operadores lógicos estrictos Y palabras reservadas
      category =
          '${AppConstants.categoryOperatorLogical} (${AppConstants.categoryReservedWord})';
    } else if (lexeme == 'if' ||
        lexeme == 'unless' ||
        lexeme == 'case' ||
        lexeme == 'cond' ||
        lexeme == 'when' ||
        lexeme == 'else' ||
        lexeme == 'do' ||
        lexeme == 'end' ||
        lexeme == 'with') {
      // Palabras reservadas de control de flujo
      category =
          '${AppConstants.categoryControlFlow} (${AppConstants.categoryReservedWord})';
    } else if (lexeme == 'def' ||
        lexeme == 'defmodule' ||
        lexeme == 'defp' ||
        lexeme == 'defmacro' ||
        lexeme == 'fn') {
      // Palabras reservadas para definiciones
      category =
          '${AppConstants.categoryDefinition} (${AppConstants.categoryReservedWord})';
    } else if (lexeme == 'for' || lexeme == 'in') {
      // Palabras reservadas para iteraciones/comprehensions
      category =
          '${AppConstants.categoryIteration} (${AppConstants.categoryReservedWord})';
    } else if (lexeme == 'try' ||
        lexeme == 'catch' ||
        lexeme == 'rescue' ||
        lexeme == 'after') {
      // Palabras reservadas para manejo de errores
      category =
          '${AppConstants.categoryErrorHandling} (${AppConstants.categoryReservedWord})';
    } else if (lexeme == 'import' ||
        lexeme == 'require' ||
        lexeme == 'alias' ||
        lexeme == 'use') {
      // Palabras reservadas para directivas de módulos
      category =
          '${AppConstants.categoryModuleDirective} (${AppConstants.categoryReservedWord})';
    } else if (reservedWords.contains(lexeme)) {
      // Esta condición no debería alcanzarse ya que todas las palabras reservadas
      // están categorizadas arriba. Se mantiene como fallback de seguridad.
      category = AppConstants.categoryReservedWord;
    } else {
      // Identificador normal
      category = AppConstants.categoryIdentifier;
    }

    return _TokenResult(
      token: Token(
        lexeme: lexeme,
        category: category,
        position: Position(line: line, column: column),
      ),
      newIndex: i,
      newColumn: column + buffer.length, // Columna después del identificador
    );
  }

  /// Reconoce una lista de caracteres delimitada por comillas simples.
  ///
  /// En Elixir, las comillas simples representan listas de caracteres (charlists),
  /// que son diferentes de las cadenas (strings) que usan comillas dobles.
  ///
  /// Autómata finito determinista:
  /// - Estado inicial: Lee el carácter "'"
  /// - Transición: Lee caracteres considerando secuencias de escape (\)
  /// - Estado de aceptación: Cuando encuentra "'" de cierre
  /// - Estado de error: Si encuentra '\n' o fin de archivo antes de cerrar
  ///
  /// [code] El código fuente completo
  /// [start] Índice donde comienza la lista de caracteres
  /// [line] Número de línea actual
  /// [column] Número de columna actual
  ///
  /// Retorna un [_TokenResult] con el token LISTA_CARACTERES o error si no se cierra
  _TokenResult _recognizeCharList(
      String code, int start, int line, int column) {
    int i = start;
    final buffer = StringBuffer();
    int currentColumn = column;

    // Estado inicial: leemos '
    buffer.write(code[i]);
    i++;
    currentColumn++;

    // Leemos hasta encontrar ' (considerando escape)
    while (i < code.length) {
      if (code[i] == '\\') {
        // Carácter de escape
        buffer.write(code[i]);
        i++;
        currentColumn++;
        if (i < code.length) {
          buffer.write(code[i]);
          i++;
          currentColumn++;
        }
      } else if (code[i] == "'") {
        // Fin de lista de caracteres
        buffer.write(code[i]);
        i++;
        currentColumn++;
        return _TokenResult(
          token: Token(
            lexeme: buffer.toString(),
            category: AppConstants.categoryCharList,
            position: Position(line: line, column: column),
          ),
          newIndex: i,
          newColumn: currentColumn,
        );
      } else if (code[i] == '\n') {
        // Lista de caracteres sin cerrar (salto de línea antes de cerrar)
        return _TokenResult(
          error: '${AppConstants.errorUnclosedString} $line:$column',
          newIndex: i,
          newColumn: currentColumn,
        );
      } else {
        buffer.write(code[i]);
        i++;
        currentColumn++;
      }
    }

    // Lista de caracteres sin cerrar (fin de archivo)
    return _TokenResult(
      error: 'Lista de caracteres sin cerrar en posición $line:$column',
      newIndex: i,
      newColumn: currentColumn,
    );
  }

  /// Reconoce un átomo de Elixir.
  ///
  /// Los átomos en Elixir empiezan con ':' seguido de un identificador o una cadena.
  /// Ejemplos: :ok, :error, :"atom with spaces"
  ///
  /// Autómata finito determinista:
  /// - Estado inicial: Lee el carácter ':'
  /// - Transición: Si sigue '"', lee como cadena hasta cerrar
  ///                Si sigue letra/_, lee como identificador
  /// - Estado de aceptación: Retorna el token ATOMO
  ///
  /// [code] El código fuente completo
  /// [start] Índice donde comienza el átomo
  /// [line] Número de línea actual
  /// [column] Número de columna actual
  ///
  /// Retorna un [_TokenResult] con el token ATOMO
  _TokenResult _recognizeAtom(String code, int start, int line, int column) {
    int i = start;
    final buffer = StringBuffer();
    buffer.write(code[i]); // Escribir ':'
    i++;

    // Si sigue una comilla doble, es un átomo con cadena
    if (i < code.length && code[i] == '"') {
      // Leer como cadena hasta cerrar
      buffer.write(code[i]);
      i++;
      while (i < code.length && code[i] != '"') {
        if (code[i] == '\\') {
          buffer.write(code[i]);
          i++;
          if (i < code.length) {
            buffer.write(code[i]);
            i++;
          }
        } else {
          buffer.write(code[i]);
          i++;
        }
      }
      if (i < code.length) {
        buffer.write(code[i]); // Escribir '"' de cierre
        i++;
      }
    } else {
      // Leer como identificador
      while (i < code.length &&
          (_isLetter(code[i]) ||
              _isDigit(code[i]) ||
              code[i] == '_' ||
              code[i] == '@' ||
              code[i] == '?' ||
              code[i] == '!')) {
        buffer.write(code[i]);
        i++;
      }
    }

    return _TokenResult(
      token: Token(
        lexeme: buffer.toString(),
        category: AppConstants.categoryAtom,
        position: Position(line: line, column: column),
      ),
      newIndex: i,
      newColumn: column + buffer.length,
    );
  }

  /// Reconoce un sigilo de Elixir.
  ///
  /// Los sigilos en Elixir empiezan con '~' seguido de una letra y un delimitador.
  /// Ejemplos: ~r/regex/, ~s"string", ~w(list of words)
  ///
  /// Autómata finito determinista:
  /// - Estado inicial: Lee el carácter '~'
  /// - Transición: Lee la letra del sigilo y luego el contenido hasta el delimitador de cierre
  /// - Estado de aceptación: Retorna el token SIGILO
  ///
  /// [code] El código fuente completo
  /// [start] Índice donde comienza el sigilo
  /// [line] Número de línea actual
  /// [column] Número de columna actual
  ///
  /// Retorna un [_TokenResult] con el token SIGILO
  _TokenResult _recognizeSigil(String code, int start, int line, int column) {
    int i = start;
    final buffer = StringBuffer();
    buffer.write(code[i]); // Escribir '~'
    i++;

    // Leer la letra del sigilo (r, s, w, c, etc.)
    if (i < code.length && _isLetter(code[i])) {
      buffer.write(code[i]);
      i++;
    }

    // Determinar el delimitador de apertura
    String? openingDelimiter;
    String? closingDelimiter;
    if (i < code.length) {
      final char = code[i];
      if (char == '/' ||
          char == '|' ||
          char == '"' ||
          char == "'" ||
          char == '(' ||
          char == '[' ||
          char == '{' ||
          char == '<') {
        openingDelimiter = char;
        // Determinar el delimitador de cierre correspondiente
        switch (char) {
          case '(':
            closingDelimiter = ')';
            break;
          case '[':
            closingDelimiter = ']';
            break;
          case '{':
            closingDelimiter = '}';
            break;
          case '<':
            closingDelimiter = '>';
            break;
          default:
            closingDelimiter = char;
        }
        buffer.write(code[i]);
        i++;
      }
    }

    // Leer el contenido hasta encontrar el delimitador de cierre
    if (openingDelimiter != null && closingDelimiter != null) {
      while (i < code.length) {
        if (code[i] == closingDelimiter) {
          buffer.write(code[i]);
          i++;
          break;
        } else if (code[i] == '\\' && i + 1 < code.length) {
          // Carácter de escape
          buffer.write(code[i]);
          i++;
          buffer.write(code[i]);
          i++;
        } else {
          buffer.write(code[i]);
          i++;
        }
      }
    }

    return _TokenResult(
      token: Token(
        lexeme: buffer.toString(),
        category: AppConstants.categorySigil,
        position: Position(line: line, column: column),
      ),
      newIndex: i,
      newColumn: column + buffer.length,
    );
  }

  /// Reconoce un nombre de módulo (empieza con letra mayúscula).
  ///
  /// En Elixir, los nombres de módulos empiezan con letra mayúscula.
  /// Ejemplos: IO, String, MyModule
  ///
  /// Autómata finito determinista:
  /// - Estado inicial: Lee una letra mayúscula
  /// - Transición: Lee letras, dígitos o guiones bajos
  /// - Estado de aceptación: Retorna el token NOMBRE_MODULO
  ///
  /// [code] El código fuente completo
  /// [start] Índice donde comienza el nombre del módulo
  /// [line] Número de línea actual
  /// [column] Número de columna actual
  ///
  /// Retorna un [_TokenResult] con el token NOMBRE_MODULO
  _TokenResult _recognizeModuleName(
      String code, int start, int line, int column) {
    int i = start;
    final buffer = StringBuffer();

    // Leemos letras, dígitos y guiones bajos
    while (i < code.length &&
        (_isLetter(code[i]) || _isDigit(code[i]) || code[i] == '_')) {
      buffer.write(code[i]);
      i++;
    }

    return _TokenResult(
      token: Token(
        lexeme: buffer.toString(),
        category: AppConstants.categoryModuleName,
        position: Position(line: line, column: column),
      ),
      newIndex: i,
      newColumn: column + buffer.length,
    );
  }

  /// Reconoce operadores y símbolos del lenguaje.
  ///
  /// Autómata finito determinista que verifica operadores en orden de longitud:
  /// 1. Operadores de 3 caracteres (===, !==)
  /// 2. Operadores de 2 caracteres (==, !=, <=, >=, ->, |>, &&, ||, ++, --, +=, -=, *=, /=, %=, <>, ::)
  /// 3. Operadores de 1 carácter (+, -, *, /, %, <, >, =, !, ., @, [, ], &, |, ~, (, ), {, }, ;, ,)
  ///
  /// Categorías reconocidas:
  /// - OPERADOR_ARITMETICO: +, -, *, /, %
  /// - OPERADOR_COMPARACION: ==, !=, ===, !==, <=, >=, <, >
  /// - OPERADOR_LOGICO: &&, ||, ! (operadores de cortocircuito)
  ///   También: 'and', 'or', 'not' son palabras reservadas categorizadas como OPERADOR_LOGICO (PALABRA_RESERVADA)
  /// - OPERADOR_ASIGNACION: =, +=, -=, *=, /=, %=
  ///   Nota: +=, -=, *=, /=, %= NO existen en Elixir real (lenguaje inmutable)
  /// - OPERADOR_ESPECIAL: ->, |>, ., <>, ::, @, &, |, ~, ++, -- (operadores específicos de Elixir)
  ///   Nota: ++ es concatenación de listas, -- es diferencia de listas (NO son incremento/decremento)
  /// - BOOLEANO (PALABRA_RESERVADA): true, false (literales booleanos que también son palabras reservadas)
  /// - NIL (PALABRA_RESERVADA): nil (literal especial que representa ausencia de valor, también es palabra reservada)
  /// - OPERADOR_LOGICO (PALABRA_RESERVADA): and, or, not (operadores lógicos estrictos que también son palabras reservadas)
  /// - PALABRA_RESERVADA: def, defmodule, case, if, etc. (palabras reservadas del lenguaje)
  /// - PARENTESIS_APERTURA/CIERRE: (, )
  /// - LLAVE_APERTURA/CIERRE: {, }, [, ]
  /// - TERMINAL: ;
  /// - SEPARADOR: ,
  ///
  /// [code] El código fuente completo
  /// [start] Índice donde comienza el operador/símbolo
  /// [line] Número de línea actual
  /// [column] Número de columna actual
  ///
  /// Retorna un [_TokenResult] con el token reconocido o null si no es reconocido
  _TokenResult _recognizeOperatorOrSymbol(
      String code, int start, int line, int column) {
    int i = start;
    final char = code[i];

    // Operadores de tres caracteres (verificar primero para evitar ambigüedad)
    if (i < code.length - 2) {
      final threeChar = code.substring(i, i + 3);

      // Operadores de comparación de 3 caracteres
      if (threeChar == '===' || threeChar == '!==') {
        return _TokenResult(
          token: Token(
            lexeme: threeChar,
            category: AppConstants.categoryOperatorComparison,
            position: Position(line: line, column: column),
          ),
          newIndex: i + 3,
          newColumn: column + 3,
        );
      }
    }

    // Operadores de dos caracteres
    if (i < code.length - 1) {
      final twoChar = code.substring(i, i + 2);

      // Operadores de comparación de 2 caracteres
      if (twoChar == '==' ||
          twoChar == '!=' ||
          twoChar == '<=' ||
          twoChar == '>=') {
        return _TokenResult(
          token: Token(
            lexeme: twoChar,
            category: AppConstants.categoryOperatorComparison,
            position: Position(line: line, column: column),
          ),
          newIndex: i + 2,
          newColumn: column + 2,
        );
      }

      // Operador de concatenación de cadenas (<>) - debe verificarse antes que < y >
      if (twoChar == '<>') {
        return _TokenResult(
          token: Token(
            lexeme: twoChar,
            category: AppConstants.categoryOperatorSpecial,
            position: Position(line: line, column: column),
          ),
          newIndex: i + 2,
          newColumn: column + 2,
        );
      }

      // Operador de especificación de tipos (::)
      if (twoChar == '::') {
        return _TokenResult(
          token: Token(
            lexeme: twoChar,
            category: AppConstants.categoryOperatorSpecial,
            position: Position(line: line, column: column),
          ),
          newIndex: i + 2,
          newColumn: column + 2,
        );
      }

      // Operadores especiales de Elixir
      if (twoChar == '->' || twoChar == '|>') {
        return _TokenResult(
          token: Token(
            lexeme: twoChar,
            category: AppConstants.categoryOperatorSpecial,
            position: Position(line: line, column: column),
          ),
          newIndex: i + 2,
          newColumn: column + 2,
        );
      }

      // Operador de comprehensions (<-)
      if (twoChar == '<-') {
        return _TokenResult(
          token: Token(
            lexeme: twoChar,
            category: AppConstants.categoryOperatorSpecial,
            position: Position(line: line, column: column),
          ),
          newIndex: i + 2,
          newColumn: column + 2,
        );
      }

      // Operadores lógicos
      if (twoChar == '&&' || twoChar == '||') {
        return _TokenResult(
          token: Token(
            lexeme: twoChar,
            category: AppConstants.categoryOperatorLogical,
            position: Position(line: line, column: column),
          ),
          newIndex: i + 2,
          newColumn: column + 2,
        );
      }

      // Operadores de listas (++ concatenación, -- diferencia)
      // NOTA: En Elixir NO existen operadores de incremento/decremento como en otros lenguajes
      // ++ es concatenación de listas: [1, 2] ++ [3] → [1, 2, 3]
      // -- es diferencia de listas: [1, 2, 3] -- [2] → [1, 3]
      if (twoChar == '++' || twoChar == '--') {
        return _TokenResult(
          token: Token(
            lexeme: twoChar,
            category: AppConstants.categoryOperatorSpecial,
            position: Position(line: line, column: column),
          ),
          newIndex: i + 2,
          newColumn: column + 2,
        );
      }

      // NOTA: Los operadores de asignación +=, -=, *=, /=, %= NO existen en Elixir
      // Elixir es un lenguaje funcional inmutable, no tiene asignación modificadora
      // Estos operadores se reconocen pero no son válidos en Elixir real
      // Se mantienen para compatibilidad con análisis léxico básico
      if (twoChar == '+=' ||
          twoChar == '-=' ||
          twoChar == '*=' ||
          twoChar == '/=' ||
          twoChar == '%=') {
        return _TokenResult(
          token: Token(
            lexeme: twoChar,
            category: AppConstants.categoryOperatorAssignment,
            position: Position(line: line, column: column),
          ),
          newIndex: i + 2,
          newColumn: column + 2,
        );
      }
    }

    // Operadores aritméticos de un carácter
    if (char == '+' ||
        char == '-' ||
        char == '*' ||
        char == '/' ||
        char == '%') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryOperatorArithmetic,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Operadores de comparación de un carácter
    if (char == '<' || char == '>') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryOperatorComparison,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Paréntesis
    if (char == '(') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryParenthesisOpen,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }
    if (char == ')') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryParenthesisClose,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Llaves
    if (char == '{') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryBraceOpen,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }
    if (char == '}') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryBraceClose,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Terminal (fin de sentencia)
    if (char == ';') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryTerminal,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Separador (coma)
    if (char == ',') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categorySeparator,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Operador de asignación simple
    if (char == '=') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryOperatorAssignment,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Operador de pinning (^) - usado para hacer pattern matching con variables existentes
    if (char == '^') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryOperatorSpecial,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Operador lógico NOT
    if (char == '!') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryOperatorLogical,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Operador de acceso (punto) - usado para acceso a funciones de módulos (ej: IO.puts)
    if (char == '.') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryOperatorSpecial,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Atributo de módulo (@) - usado para @moduledoc, @doc, @spec, etc.
    if (char == '@') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryOperatorSpecial,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Corchetes para listas
    if (char == '[') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryBraceOpen,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }
    if (char == ']') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryBraceClose,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Operador de función anónima (&)
    if (char == '&') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryOperatorSpecial,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Operador pipe (|) - usado en pattern matching
    if (char == '|') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryOperatorSpecial,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // Operador sigilo (~) - usado para sigilos como ~r, ~s, etc.
    if (char == '~') {
      return _TokenResult(
        token: Token(
          lexeme: char,
          category: AppConstants.categoryOperatorSpecial,
          position: Position(line: line, column: column),
        ),
        newIndex: i + 1,
        newColumn: column + 1,
      );
    }

    // No reconocido
    return _TokenResult(
      error: null,
      newIndex: i,
      newColumn: column,
    );
  }

  // ============================================================================
  // FUNCIONES AUXILIARES
  // ============================================================================
  // Estas funciones verifican tipos de caracteres usando comparaciones ASCII
  // sin hacer uso de expresiones regulares del lenguaje.

  /// Verifica si un carácter es un dígito (0-9).
  ///
  /// Usa comparación de códigos ASCII para determinar si el carácter
  /// está en el rango de dígitos (48-57 en ASCII).
  ///
  /// [char] El carácter a verificar (debe ser un String de longitud 1)
  ///
  /// Retorna true si el carácter es un dígito, false en caso contrario
  bool _isDigit(String char) {
    return char.length == 1 &&
        char.codeUnitAt(0) >= 48 &&
        char.codeUnitAt(0) <= 57;
  }

  /// Verifica si un carácter es una letra (a-z, A-Z).
  ///
  /// Usa comparación de códigos ASCII para determinar si el carácter
  /// está en el rango de letras mayúsculas (65-90) o minúsculas (97-122).
  ///
  /// [char] El carácter a verificar
  ///
  /// Retorna true si el carácter es una letra, false en caso contrario
  bool _isLetter(String char) {
    if (char.isEmpty) return false;
    final code = char.codeUnitAt(0);
    return (code >= 65 && code <= 90) || // A-Z (ASCII 65-90)
        (code >= 97 && code <= 122); // a-z (ASCII 97-122)
  }

  /// Verifica si un carácter es una letra mayúscula (A-Z).
  ///
  /// [char] El carácter a verificar
  ///
  /// Retorna true si el carácter es una letra mayúscula, false en caso contrario
  bool _isUpperCase(String char) {
    if (char.isEmpty) return false;
    final code = char.codeUnitAt(0);
    return code >= 65 && code <= 90; // A-Z (ASCII 65-90)
  }

  /// Verifica si un carácter es una letra minúscula (a-z).
  ///
  /// [char] El carácter a verificar
  ///
  /// Retorna true si el carácter es una letra minúscula, false en caso contrario
  bool _isLowerCase(String char) {
    if (char.isEmpty) return false;
    final code = char.codeUnitAt(0);
    return code >= 97 && code <= 122; // a-z (ASCII 97-122)
  }

  /// Verifica si un carácter es un espacio en blanco.
  ///
  /// Los espacios en blanco reconocidos son:
  /// - Espacio (' ')
  /// - Tabulador ('\t')
  /// - Salto de línea ('\n')
  /// - Retorno de carro ('\r')
  ///
  /// [char] El carácter a verificar
  ///
  /// Retorna true si el carácter es un espacio en blanco, false en caso contrario
  bool _isWhitespace(String char) {
    return char == ' ' || char == '\t' || char == '\n' || char == '\r';
  }
}

/// Clase auxiliar que encapsula el resultado del reconocimiento de un token.
///
/// Esta clase se usa internamente para retornar información sobre el proceso
/// de reconocimiento de tokens, incluyendo:
/// - El token reconocido (si fue exitoso)
/// - El error encontrado (si hubo alguno)
/// - La nueva posición en el código fuente después del reconocimiento
///
/// Permite a los métodos de reconocimiento retornar tanto el token como
/// información sobre cómo avanzar en el análisis del código fuente.
class _TokenResult {
  final Token? token;
  final String? error;
  final int newIndex;
  final int newColumn;
  final int? newLine;

  _TokenResult({
    this.token,
    this.error,
    required this.newIndex,
    required this.newColumn,
    this.newLine,
  });
}
