import 'package:flutter/material.dart';
import 'package:analizador_lexico_elixir/constants/app_constants.dart';

/// Utilidades para trabajar con categorías de tokens
class CategoryUtils {
  /// Obtiene el color de fondo según la categoría del token
  static Color getCategoryColor(String category, ColorScheme colorScheme) {
    // Manejar categorías compuestas (ej: "BOOLEANO (PALABRA_RESERVADA)")
    final baseCategory = category.split(' ').first;
    
    if (category.contains(AppConstants.categoryReservedWord)) {
      // Si contiene PALABRA_RESERVADA, usar color según la categoría específica
      if (baseCategory == AppConstants.categoryBoolean) {
        return AppConstants.categoryBooleanBg;
      } else if (baseCategory == AppConstants.categoryNil) {
        return AppConstants.categoryNilBg;
      } else if (baseCategory == AppConstants.categoryOperatorLogical) {
        return AppConstants.categoryOperatorBg;
      } else if (baseCategory == AppConstants.categoryControlFlow ||
                 baseCategory == AppConstants.categoryDefinition ||
                 baseCategory == AppConstants.categoryIteration ||
                 baseCategory == AppConstants.categoryErrorHandling ||
                 baseCategory == AppConstants.categoryModuleDirective) {
        // Usar color de palabra reservada para categorías específicas
        return AppConstants.categoryReservedWordBg;
      }
      return AppConstants.categoryReservedWordBg;
    } else if (category == AppConstants.categoryReservedWord) {
      return AppConstants.categoryReservedWordBg;
    } else if (category == AppConstants.categoryNumberInteger || category == AppConstants.categoryNumberDecimal) {
      return AppConstants.categoryNumberBg;
    } else if (category == AppConstants.categoryString) {
      return AppConstants.categoryStringBg;
    } else if (category == AppConstants.categoryCharList) {
      return AppConstants.categoryStringBg; // Mismo color que strings
    } else if (category == AppConstants.categoryAtom) {
      return AppConstants.categoryIdentifierBg; // Similar a identificadores
    } else if (category == AppConstants.categoryModuleName) {
      return AppConstants.categoryReservedWordBg; // Similar a palabras reservadas
    } else if (category == AppConstants.categorySigil) {
      return AppConstants.categoryOperatorBg; // Similar a operadores
    } else if (category == AppConstants.categoryBoolean || baseCategory == AppConstants.categoryBoolean) {
      return AppConstants.categoryBooleanBg;
    } else if (category == AppConstants.categoryNil || baseCategory == AppConstants.categoryNil) {
      return AppConstants.categoryNilBg;
    } else if (category.contains(AppConstants.categoryOperator) || baseCategory.contains(AppConstants.categoryOperator)) {
      return AppConstants.categoryOperatorBg;
    } else if (category == AppConstants.categoryIdentifier) {
      return AppConstants.categoryIdentifierBg;
    } else if (category.contains(AppConstants.categoryComment)) {
      return AppConstants.categoryCommentBg;
    }
    return colorScheme.surfaceContainerHighest;
  }

  /// Obtiene el color del texto según la categoría del token
  static Color getCategoryTextColor(String category, ColorScheme colorScheme) {
    // Manejar categorías compuestas (ej: "BOOLEANO (PALABRA_RESERVADA)")
    final baseCategory = category.split(' ').first;
    
    if (category.contains(AppConstants.categoryReservedWord)) {
      // Si contiene PALABRA_RESERVADA, usar color según la categoría base
      if (baseCategory == AppConstants.categoryBoolean) {
        return AppConstants.categoryBooleanText;
      } else if (baseCategory == AppConstants.categoryNil) {
        return AppConstants.categoryNilText;
      } else if (baseCategory == AppConstants.categoryOperatorLogical) {
        return AppConstants.categoryOperatorText;
      } else if (baseCategory == AppConstants.categoryControlFlow ||
                 baseCategory == AppConstants.categoryDefinition ||
                 baseCategory == AppConstants.categoryIteration ||
                 baseCategory == AppConstants.categoryErrorHandling ||
                 baseCategory == AppConstants.categoryModuleDirective) {
        // Usar color de palabra reservada para categorías específicas
        return AppConstants.categoryReservedWordText;
      }
      return AppConstants.categoryReservedWordText;
    } else if (category == AppConstants.categoryReservedWord) {
      return AppConstants.categoryReservedWordText;
    } else if (category == AppConstants.categoryNumberInteger || category == AppConstants.categoryNumberDecimal) {
      return AppConstants.categoryNumberText;
    } else if (category == AppConstants.categoryString) {
      return AppConstants.categoryStringText;
    } else if (category == AppConstants.categoryCharList) {
      return AppConstants.categoryStringText; // Mismo color que strings
    } else if (category == AppConstants.categoryAtom) {
      return AppConstants.categoryIdentifierText; // Similar a identificadores
    } else if (category == AppConstants.categoryModuleName) {
      return AppConstants.categoryReservedWordText; // Similar a palabras reservadas
    } else if (category == AppConstants.categorySigil) {
      return AppConstants.categoryOperatorText; // Similar a operadores
    } else if (category == AppConstants.categoryBoolean || baseCategory == AppConstants.categoryBoolean) {
      return AppConstants.categoryBooleanText;
    } else if (category == AppConstants.categoryNil || baseCategory == AppConstants.categoryNil) {
      return AppConstants.categoryNilText;
    } else if (category.contains(AppConstants.categoryOperator) || baseCategory.contains(AppConstants.categoryOperator)) {
      return AppConstants.categoryOperatorText;
    } else if (category == AppConstants.categoryIdentifier) {
      return AppConstants.categoryIdentifierText;
    } else if (category.contains(AppConstants.categoryComment)) {
      return AppConstants.categoryCommentText;
    }
    return colorScheme.onSurface;
  }

  /// Obtiene el icono según la categoría del token
  static IconData getCategoryIcon(String category) {
    // Manejar categorías compuestas (ej: "BOOLEANO (PALABRA_RESERVADA)")
    final baseCategory = category.split(' ').first;
    
    if (category == AppConstants.categoryNumberInteger || category == AppConstants.categoryNumberDecimal) {
      return AppConstants.iconNumbers;
    } else if (category == AppConstants.categoryIdentifier) {
      return AppConstants.iconLabel;
    } else if (category == AppConstants.categoryReservedWord || category.contains(AppConstants.categoryReservedWord)) {
      // Si es palabra reservada o contiene palabra reservada, usar icono según categoría específica
      if (baseCategory == AppConstants.categoryBoolean || baseCategory == AppConstants.categoryNil) {
        return AppConstants.iconInfo; // Icono informativo para literales especiales
      } else if (baseCategory == AppConstants.categoryOperatorLogical) {
        return AppConstants.iconCalculate; // Icono de operador para operadores lógicos
      } else if (baseCategory == AppConstants.categoryControlFlow) {
        return AppConstants.iconCode; // Icono de código para control de flujo
      } else if (baseCategory == AppConstants.categoryDefinition) {
        return AppConstants.iconBookmark; // Icono de bookmark para definiciones
      } else if (baseCategory == AppConstants.categoryIteration) {
        return AppConstants.iconCalculate; // Icono de operador para iteraciones
      } else if (baseCategory == AppConstants.categoryErrorHandling) {
        return AppConstants.iconError; // Icono de error para manejo de errores
      } else if (baseCategory == AppConstants.categoryModuleDirective) {
        return AppConstants.iconBookmark; // Icono de bookmark para directivas de módulos
      }
      return AppConstants.iconBookmark;
    } else if (category == AppConstants.categoryBoolean || baseCategory == AppConstants.categoryBoolean) {
      return AppConstants.iconCalculate; // Usar icono de operador para booleanos
    } else if (category == AppConstants.categoryNil || baseCategory == AppConstants.categoryNil) {
      return AppConstants.iconInfo; // Icono informativo para nil
    } else if (category.contains(AppConstants.categoryOperator) || baseCategory.contains(AppConstants.categoryOperator)) {
      return AppConstants.iconCalculate;
    } else if (category.contains(AppConstants.categoryParenthesis) || category.contains(AppConstants.categoryBrace)) {
      return AppConstants.iconCode;
    } else if (category == AppConstants.categoryTerminal || category == AppConstants.categorySeparator) {
      return AppConstants.iconMoreHoriz;
    } else if (category == AppConstants.categoryString || category == AppConstants.categoryCharList) {
      return AppConstants.iconTextFields;
    } else if (category == AppConstants.categoryAtom) {
      return AppConstants.iconLabel; // Similar a identificadores
    } else if (category == AppConstants.categoryModuleName) {
      return AppConstants.iconBookmark; // Similar a palabras reservadas
    } else if (category == AppConstants.categorySigil) {
      return AppConstants.iconCalculate; // Similar a operadores
    } else if (category.contains(AppConstants.categoryComment)) {
      return AppConstants.iconComment;
    } else if (category == AppConstants.categoryError) {
      return AppConstants.iconError;
    }
    return AppConstants.iconInfo;
  }
}

