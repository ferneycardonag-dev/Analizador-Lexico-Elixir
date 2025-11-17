# Analizador Léxico para Elixir

Analizador léxico desarrollado en Dart con Flutter para el lenguaje de programación Elixir.

## Descripción

Este proyecto implementa un analizador léxico completo que reconoce los tokens del lenguaje Elixir mediante autómatas finitos deterministas (AFD), sin hacer uso de expresiones regulares del lenguaje de programación.

## Características

- ✅ Reconocimiento de números enteros y decimales
- ✅ Identificadores (máximo 15 caracteres)
- ✅ Palabras reservadas de Elixir (más de 8)
- ✅ Operadores aritméticos, de comparación, lógicos y de asignación
- ✅ Operadores de incremento/decremento
- ✅ Paréntesis y llaves (apertura y cierre)
- ✅ Terminal (fin de sentencia) y separador (coma)
- ✅ Cadenas de caracteres con soporte para caracteres de escape
- ✅ Comentarios de línea y de bloque
- ✅ Detección de errores léxicos:
  - Cadenas sin cerrar
  - Comentarios de bloque sin cerrar
  - Identificadores muy largos
  - Tokens no reconocidos

## Requisitos

- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0

## Instalación

1. Clona el repositorio:
```bash
git clone <url-del-repositorio>
cd analizador-lexico-elixir
```

2. Instala las dependencias:
```bash
flutter pub get
```

3. Ejecuta la aplicación:
```bash
flutter run
```

## Uso

1. Abre la aplicación
2. Escribe código Elixir en el área de texto
3. Presiona el botón "Analizar Léxicamente"
4. Revisa los tokens encontrados en la tabla
5. Revisa los errores encontrados (si los hay)

## Estructura del Proyecto

```
lib/
├── main.dart              # Interfaz gráfica principal
├── lexical_analyzer.dart  # Implementación del analizador léxico
└── token.dart            # Definición de clases Token, Position y AnalysisResult
```

## Tokens Reconocidos

### Palabras Reservadas
- `def`, `defmodule`, `defp`, `defmacro`, `case`, `cond`, `if`, `unless`
- `do`, `end`, `when`, `else`, `true`, `false`, `nil`, `fn`, `->`, `|>`
- `import`, `require`, `alias`, `use`, `with`, `for`, `try`, `catch`, `rescue`

### Operadores Aritméticos
- `+`, `-`, `*`, `/`, `%`

### Operadores de Comparación
- `==`, `!=`, `===`, `!==`, `<=`, `>=`, `<`, `>`

### Operadores Lógicos
- `&&`, `||`, `!`

### Operadores de Asignación
- `=`, `+=`, `-=`, `*=`, `/=`, `%=`

### Operadores de Incremento/Decremento
- `++`, `--`

### Otros Símbolos
- Paréntesis: `(`, `)`
- Llaves: `{`, `}`
- Terminal: `;`
- Separador: `,`

## Autómatas Finitos Deterministas

Los autómatas están implementados como funciones que procesan carácter por carácter usando estructuras de control (bucles y condicionales), sin hacer uso de expresiones regulares del lenguaje.

## Errores Detectados

El analizador detecta los siguientes errores léxicos:

1. **Cadena sin cerrar**: Cuando una cadena de caracteres no se cierra antes del final de línea o archivo
2. **Comentario de bloque sin cerrar**: Cuando un comentario `/* ... */` no se cierra
3. **Identificador muy largo**: Cuando un identificador excede los 15 caracteres permitidos
4. **Token no reconocido**: Cuando se encuentra un carácter que no corresponde a ningún token válido

## Notas

- El analizador NO detecta errores de sintaxis ni semánticos
- Los espacios en blanco se ignoran (no se generan tokens para ellos)
- Los comentarios se reconocen pero no se procesan como tokens de código

## Autor

Desarrollado como proyecto académico para el análisis léxico del lenguaje Elixir.

## Licencia

Este proyecto es de uso educativo.

