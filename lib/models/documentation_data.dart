/// Modelo de datos para la documentación de tokens
class DocumentationData {
  final String title;
  final String category;
  final String description;
  final String regex;
  final List<String> examples;

  DocumentationData({
    required this.title,
    required this.category,
    required this.description,
    required this.regex,
    required this.examples,
  });

  /// Convierte el objeto a un Map para compatibilidad con el código existente
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'description': description,
      'regex': regex,
      'examples': examples,
    };
  }
}

/// Repositorio de datos de documentación
class DocumentationRepository {
  /// Obtiene toda la documentación disponible
  static List<Map<String, dynamic>> getAllDocumentation() {
    return [
      {
        'title': 'Números Enteros',
        'category': 'NUMERO_ENTERO',
        'description': 'Secuencia de uno o más dígitos del 0 al 9.',
        'regex': '[0-9]+',
        'examples': ['0', '42', '123', '9999'],
      },
      {
        'title': 'Números Decimales',
        'category': 'NUMERO_DECIMAL',
        'description':
            'Secuencia de dígitos, seguida de un punto decimal, seguida de una o más dígitos.',
        'regex': '[0-9]+\\.[0-9]+',
        'examples': ['3.14', '0.5', '123.456', '99.99'],
      },
      {
        'title': 'Identificadores',
        'category': 'IDENTIFICADOR',
        'description':
            'Comienza con una letra minúscula o guion bajo, seguido de hasta 14 caracteres que pueden ser letras, dígitos o guiones bajos. Máximo 15 caracteres en total. NOTA: Los identificadores que comienzan con letra mayúscula se reconocen como nombres de módulos.',
        'regex': '[a-z_][a-zA-Z0-9_]{0,14}',
        'examples': ['variable', '_privada', 'miVariable123', 'mi_funcion'],
      },
      {
        'title': 'Palabras Reservadas',
        'category': 'PALABRA_RESERVADA',
        'description':
            'Palabras específicas del lenguaje Elixir que tienen significado especial. Las palabras reservadas están categorizadas según su función específica.',
        'regex':
            'def|defmodule|defp|defmacro|case|cond|if|unless|do|end|when|else|after|fn|import|require|alias|use|with|for|try|catch|rescue|in',
        'examples': [
          'with'
        ],
      },
      {
        'title': 'Control de Flujo',
        'category': 'CONTROL_FLUJO (PALABRA_RESERVADA)',
        'description':
            'Palabras reservadas utilizadas para controlar el flujo de ejecución del programa. Incluye estructuras condicionales, bloques de código y construcciones especiales como with.',
        'regex': 'if|unless|case|cond|when|else|do|end|with',
        'examples': ['if', 'unless', 'case', 'cond', 'when', 'else', 'do', 'end', 'with'],
      },
      {
        'title': 'Definiciones',
        'category': 'DEFINICION (PALABRA_RESERVADA)',
        'description':
            'Palabras reservadas utilizadas para definir módulos, funciones y macros.',
        'regex': 'def|defmodule|defp|defmacro|fn',
        'examples': ['def', 'defmodule', 'defp', 'defmacro', 'fn'],
      },
      {
        'title': 'Iteraciones',
        'category': 'ITERACION (PALABRA_RESERVADA)',
        'description':
            'Palabras reservadas utilizadas para iteraciones y comprehensions de listas.',
        'regex': 'for|in',
        'examples': ['for', 'in'],
      },
      {
        'title': 'Manejo de Errores',
        'category': 'MANEJO_ERRORES (PALABRA_RESERVADA)',
        'description':
            'Palabras reservadas utilizadas para manejar excepciones y errores.',
        'regex': 'try|catch|rescue|after',
        'examples': ['try', 'catch', 'rescue', 'after'],
      },
      {
        'title': 'Directivas de Módulos',
        'category': 'DIRECTIVA_MODULO (PALABRA_RESERVADA)',
        'description':
            'Palabras reservadas utilizadas para importar, requerir y alias de módulos.',
        'regex': 'import|require|alias|use',
        'examples': ['import', 'require', 'alias', 'use'],
      },
      {
        'title': 'Booleanos',
        'category': 'BOOLEANO (PALABRA_RESERVADA)',
        'description':
            'Literales booleanos que representan valores de verdad. true y false son átomos especiales en Elixir que también son palabras reservadas.',
        'regex': 'true|false',
        'examples': ['true', 'false'],
      },
      {
        'title': 'Nil',
        'category': 'NIL (PALABRA_RESERVADA)',
        'description':
            'Literal especial que representa la ausencia de valor. nil es un átomo en Elixir que también es una palabra reservada.',
        'regex': 'nil',
        'examples': ['nil'],
      },
      {
        'title': 'Operadores Lógicos Estrictos',
        'category': 'OPERADOR_LOGICO (PALABRA_RESERVADA)',
        'description':
            'Operadores lógicos estrictos que requieren que sus operandos sean valores booleanos. and, or, not y xor son palabras reservadas que funcionan como operadores lógicos.',
        'regex': 'and|or|not|xor',
        'examples': ['and', 'or', 'not', 'xor'],
      },
      {
        'title': 'Nombres de Módulos',
        'category': 'NOMBRE_MODULO',
        'description':
            'Identificadores que comienzan con letra mayúscula. En Elixir, estos representan nombres de módulos o alias de módulos.',
        'regex': '[A-Z][a-zA-Z0-9_]*',
        'examples': ['IO', 'String', 'MyModule', 'Elixir.String'],
      },
      {
        'title': 'Átomos',
        'category': 'ATOMO',
        'description':
            'Constantes cuyo nombre es su propio valor. Los átomos comienzan con dos puntos (:) seguidos de un identificador o una cadena entre comillas dobles.',
        'regex': ':[a-zA-Z_][a-zA-Z0-9_@?!]*|:"[^"]*"',
        'examples': [':ok', ':error', ':atom', ':"atom with spaces"', ':my_atom!'],
      },
      {
        'title': 'Listas de Caracteres',
        'category': 'LISTA_CARACTERES',
        'description':
            'Secuencia de caracteres delimitada por comillas simples. En Elixir, las comillas simples representan listas de caracteres (charlists), que son diferentes de las cadenas (strings) que usan comillas dobles.',
        'regex': "'[^'\\\\]*(\\\\.[^'\\\\]*)*'",
        'examples': [
          "'Hola'",
          "'Lista de caracteres'",
          "'Con escape\\n'"
        ],
      },
      {
        'title': 'Sigilos',
        'category': 'SIGILO',
        'description':
            'Sintaxis especial para trabajar con literales de diferentes tipos. Los sigilos comienzan con ~ seguido de una letra y un delimitador. Ejemplos: ~r para expresiones regulares, ~s para cadenas, ~w para listas de palabras.',
        'regex': '~[a-zA-Z][/|"\'()\\[\\{<][^]*[\\]})>]',
        'examples': [
          '~r/regex/',
          '~s"string"',
          '~w(list of words)',
          '~c[charlist]',
          '~R/RAW regex/'
        ],
      },
      {
        'title': 'Operadores Aritméticos',
        'category': 'OPERADOR_ARITMETICO',
        'description': 'Operadores para realizar operaciones matemáticas.',
        'regex': '\\+|\\-|\\*|/|%',
        'examples': ['+', '-', '*', '/', '%'],
      },
      {
        'title': 'Operadores de Comparación',
        'category': 'OPERADOR_COMPARACION',
        'description': 'Operadores para comparar valores.',
        'regex': '==|!=|===|!==|<=|>=|<|>',
        'examples': ['==', '!=', '===', '!==', '<=', '>=', '<', '>'],
      },
      {
        'title': 'Operadores Lógicos (Cortocircuito)',
        'category': 'OPERADOR_LOGICO',
        'description':
            'Operadores lógicos de cortocircuito que no requieren valores booleanos. && (AND), || (OR) y ! (NOT) pueden operar con cualquier tipo de dato.',
        'regex': '&&|\\|\\||!',
        'examples': ['&&', '||', '!'],
      },
      {
        'title': 'Operadores de Asignación',
        'category': 'OPERADOR_ASIGNACION',
        'description':
            'Operador de asignación (=). NOTA: Los operadores +=, -=, *=, /=, %= NO existen en Elixir real debido a que es un lenguaje inmutable. Se reconocen para compatibilidad con análisis léxico básico.',
        'regex': '=|\\+=|\\-=|\\*=|/=|%=',
        'examples': ['=', '+=', '-=', '*=', '/=', '%='],
      },
      {
        'title': 'Operadores de Listas (Concatenación y Diferencia)',
        'category': 'OPERADOR_ESPECIAL',
        'description':
            'Operadores para trabajar con listas. ++ concatena dos listas, -- calcula la diferencia entre listas. NOTA: En Elixir NO existen operadores de incremento/decremento como en otros lenguajes.',
        'regex': '\\+\\+|\\-\\-',
        'examples': ['++', '--'],
      },
      {
        'title': 'Operadores Especiales de Elixir',
        'category': 'OPERADOR_ESPECIAL',
        'description':
            'Operadores específicos del lenguaje Elixir. Incluye operadores de pipe (|>), funciones anónimas (->), comprehensions (<-), pinning (^), acceso a módulos (.), concatenación de cadenas (<>), especificación de tipos (::), atributos de módulo (@), pattern matching (&, |), sigilos (~), y operadores de listas (++, --).',
        'regex': '->|\\|>|<-|\\^|\\.|<>|::|@|&|\\||~|\\+\\+|\\-\\-',
        'examples': [
          '->',
          '|>',
          '<-',
          '^',
          '.',
          '<>',
          '::',
          '@',
          '&',
          '|',
          '~',
          '++',
          '--'
        ],
      },
      {
        'title': 'Paréntesis de Apertura',
        'category': 'PARENTESIS_APERTURA',
        'description': 'Símbolo de apertura de paréntesis.',
        'regex': '\\(',
        'examples': ['('],
      },
      {
        'title': 'Paréntesis de Cierre',
        'category': 'PARENTESIS_CIERRE',
        'description': 'Símbolo de cierre de paréntesis.',
        'regex': '\\)',
        'examples': [')'],
      },
      {
        'title': 'Llaves de Apertura',
        'category': 'LLAVE_APERTURA',
        'description': 'Símbolo de apertura de llaves.',
        'regex': '\\{',
        'examples': ['{'],
      },
      {
        'title': 'Llaves de Cierre',
        'category': 'LLAVE_CIERRE',
        'description': 'Símbolo de cierre de llaves.',
        'regex': '\\}',
        'examples': ['}'],
      },
      {
        'title': 'Corchetes de Apertura',
        'category': 'LLAVE_APERTURA',
        'description': 'Símbolo de apertura de corchetes. Usado para listas en Elixir.',
        'regex': '\\[',
        'examples': ['['],
      },
      {
        'title': 'Corchetes de Cierre',
        'category': 'LLAVE_CIERRE',
        'description': 'Símbolo de cierre de corchetes. Usado para listas en Elixir.',
        'regex': '\\]',
        'examples': [']'],
      },
      {
        'title': 'Terminal (Fin de Sentencia)',
        'category': 'TERMINAL',
        'description': 'Símbolo que indica el fin de una sentencia.',
        'regex': ';',
        'examples': [';'],
      },
      {
        'title': 'Separador (Coma)',
        'category': 'SEPARADOR',
        'description': 'Símbolo utilizado como separador de elementos.',
        'regex': ',',
        'examples': [','],
      },
      {
        'title': 'Cadenas de Caracteres',
        'category': 'CADENA_CARACTERES',
        'description':
            'Secuencia de caracteres delimitada por comillas dobles. Soporta caracteres de escape.',
        'regex': '"[^"\\\\]*(\\\\.[^"\\\\]*)*"',
        'examples': [
          '"Hola mundo"',
          '"Texto con \\"comillas\\""',
          '"Línea 1\\nLínea 2"'
        ],
      },
      {
        'title': 'Comentarios de Línea',
        'category': 'COMENTARIO_LINEA',
        'description':
            'Comentario que comienza con # y termina al final de la línea.',
        'regex': '#.*',
        'examples': ['# Este es un comentario', '# def ejemplo() do end'],
      },
      {
        'title': 'Comentarios de Bloque',
        'category': 'COMENTARIO_BLOQUE',
        'description': 'Comentario que comienza con /* y termina con */.',
        'regex': '/\\*[^*]*\\*+(?:[^/*][^*]*\\*+)*/',
        'examples': ['/* Comentario */', '/* Línea 1\nLínea 2 */'],
      },
      {
        'title': 'Error: Cadena sin Cerrar',
        'category': 'ERROR',
        'description':
            'Se detecta cuando una cadena de caracteres no se cierra antes del final de línea o archivo.',
        'regex': 'N/A',
        'examples': ['"hola', '"texto sin cerrar'],
      },
      {
        'title': 'Error: Comentario de Bloque sin Cerrar',
        'category': 'ERROR',
        'description':
            'Se detecta cuando un comentario de bloque no se cierra antes del final del archivo.',
        'regex': 'N/A',
        'examples': ['/*comentario', '/* comentario sin cerrar'],
      },
      {
        'title': 'Error: Identificador Muy Largo',
        'category': 'ERROR',
        'description':
            'Se detecta cuando un identificador excede los 15 caracteres permitidos.',
        'regex': 'N/A',
        'examples': ['identificador_muy_largo_que_excede_15_caracteres'],
      },
      {
        'title': 'Error: Token No Reconocido',
        'category': 'ERROR',
        'description':
            'Se detecta cuando se encuentra un carácter que no corresponde a ningún token válido.',
        'regex': 'N/A',
        'examples': ['¿', '€', '@'],
      },
    ];
  }
}
