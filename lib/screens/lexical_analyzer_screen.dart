import 'package:flutter/material.dart';
import 'package:analizador_lexico_elixir/lexical_analyzer.dart';
import 'package:analizador_lexico_elixir/token.dart';
import 'package:analizador_lexico_elixir/utils/category_utils.dart';
import 'package:analizador_lexico_elixir/constants/app_constants.dart';

/// Pantalla principal del analizador léxico
/// Contiene el área de texto, botón de análisis y tabla de resultados
class LexicalAnalyzerScreen extends StatefulWidget {
  const LexicalAnalyzerScreen({super.key});

  @override
  State<LexicalAnalyzerScreen> createState() => _LexicalAnalyzerScreenState();
}

/// Estado de la pantalla principal
/// Maneja la lógica de análisis y la visualización de resultados
class _LexicalAnalyzerScreenState extends State<LexicalAnalyzerScreen> {
  final TextEditingController _codeController = TextEditingController();
  final LexicalAnalyzer _analyzer = LexicalAnalyzer();
  List<Token> _tokens = [];
  List<String> _errors = [];
  bool _isAnalyzing = false;

  /// Ejecuta el análisis léxico del código ingresado
  /// Actualiza el estado con los tokens y errores encontrados
  void _analyzeCode() {
    if (_codeController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(AppConstants.emptyCodeMessage),
          backgroundColor: AppConstants.snackBarWarning,
        ),
      );
      return;
    }

    setState(() {
      _isAnalyzing = true;
    });

    final code = _codeController.text;
    final result = _analyzer.analyze(code);

    setState(() {
      _tokens = result.tokens;
      _errors = result.errors;
      _isAnalyzing = false;
    });

    // Mostrar mensaje de éxito o advertencia
    if (_errors.isEmpty && _tokens.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              '${AppConstants.analysisSuccessPrefix} ${_tokens.length} ${AppConstants.tokensFoundSuffix}'),
          backgroundColor: AppConstants.snackBarSuccess,
          duration: AppConstants.snackBarDuration,
        ),
      );
    } else if (_errors.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              '${AppConstants.analysisWithErrorsPrefix} ${_errors.length} ${AppConstants.errorsSuffix}'),
          backgroundColor: AppConstants.snackBarWarning,
          duration: AppConstants.snackBarDuration,
        ),
      );
    }
  }

  /// Limpia el área de texto y los resultados
  void _clearAll() {
    setState(() {
      _codeController.clear();
      _tokens = [];
      _errors = [];
    });
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        elevation: AppConstants.appBarElevation,
        backgroundColor: colorScheme.primary,
        foregroundColor: AppConstants.white,
        title: const Row(
          children: [
            Icon(AppConstants.iconCode, size: AppConstants.fontSizeTitle),
            SizedBox(width: AppConstants.spacingMedium),
            Text(
              AppConstants.analyzerTitle,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: AppConstants.fontSizeXXLarge,
              ),
            ),
          ],
        ),
        actions: [
          if (_tokens.isNotEmpty || _errors.isNotEmpty)
            IconButton(
              icon: const Icon(AppConstants.iconClearAll),
              tooltip: AppConstants.clearAllTooltip,
              onPressed: _clearAll,
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Área de texto para código
            Expanded(
              flex: 2,
              child: Card(
                elevation: AppConstants.elevationMedium,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(AppConstants.borderRadiusLarge),
                    border: Border.all(
                      color: colorScheme.primary.withValues(alpha: 0.3),
                      width: AppConstants.borderWidth,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.paddingNormal,
                          vertical: AppConstants.paddingMedium,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.primary.withValues(alpha: 0.1),
                          borderRadius: const BorderRadius.only(
                            topLeft:
                                Radius.circular(AppConstants.borderRadiusLarge),
                            topRight:
                                Radius.circular(AppConstants.borderRadiusLarge),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              AppConstants.iconEditNote,
                              color: colorScheme.primary,
                              size: AppConstants.iconSizeSmall,
                            ),
                            const SizedBox(width: AppConstants.spacingSmall),
                            Text(
                              AppConstants.codeElixirLabel,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.primary,
                                fontSize: AppConstants.fontSizeNormal,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding:
                              const EdgeInsets.all(AppConstants.paddingMedium),
                          child: TextField(
                            controller: _codeController,
                            maxLines: null,
                            expands: true,
                            textAlignVertical: TextAlignVertical.top,
                            decoration: const InputDecoration(
                              hintText: AppConstants.codeHint,
                              border: InputBorder.none,
                              hintStyle: TextStyle(
                                color: AppConstants.greyDark,
                                fontSize: AppConstants.fontSizeMedium,
                              ),
                            ),
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamilyMonospace,
                              fontSize: AppConstants.fontSizeNormal,
                              height: AppConstants.textHeight,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLarge),

            // Botón de análisis
            SizedBox(
              height: AppConstants.buttonHeight,
              child: ElevatedButton.icon(
                onPressed: _isAnalyzing ? null : _analyzeCode,
                icon: _isAnalyzing
                    ? const SizedBox(
                        width: AppConstants.iconSizeSmall,
                        height: AppConstants.iconSizeSmall,
                        child: CircularProgressIndicator(
                          strokeWidth: AppConstants.borderWidth,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(AppConstants.white),
                        ),
                      )
                    : const Icon(AppConstants.iconAnalytics,
                        size: AppConstants.iconSizeMedium),
                label: Text(
                  _isAnalyzing
                      ? AppConstants.analyzingButton
                      : AppConstants.analyzeButton,
                  style: const TextStyle(
                    fontSize: AppConstants.fontSizeXLarge,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: AppConstants.white,
                  elevation: AppConstants.elevationLarge,
                  shadowColor: colorScheme.primary.withValues(alpha: 0.5),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(AppConstants.borderRadiusLarge),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacingLarge),

            // Errores
            if (_errors.isNotEmpty)
              Card(
                color: AppConstants.errorBackgroundColor,
                elevation: AppConstants.elevationSmall,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(AppConstants.borderRadiusLarge),
                    border: Border.all(
                      color: AppConstants.errorBorderColor,
                      width: AppConstants.borderWidth,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.paddingNormal),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              AppConstants.iconErrorOutline,
                              color: AppConstants.errorTextColor,
                              size: AppConstants.iconSizeMedium,
                            ),
                            const SizedBox(width: AppConstants.spacingSmall),
                            Text(
                              '${AppConstants.errorsFoundLabel} (${_errors.length})',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppConstants.errorTextColor,
                                fontSize: AppConstants.fontSizeLarge,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppConstants.spacingMedium),
                        ..._errors.map((error) => Padding(
                              padding: const EdgeInsets.only(
                                  bottom: AppConstants.spacingSmall),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    '•',
                                    style: TextStyle(
                                      color: AppConstants.errorTextColor,
                                      fontSize: AppConstants.fontSizeXLarge,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(
                                      width: AppConstants.spacingSmall),
                                  Expanded(
                                    child: Text(
                                      error,
                                      style: const TextStyle(
                                        color: AppConstants.errorTextColor,
                                        fontSize: AppConstants.fontSizeMedium,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )),
                      ],
                    ),
                  ),
                ),
              ),
            if (_errors.isNotEmpty)
              const SizedBox(height: AppConstants.spacingLarge),

            // Tabla de tokens
            Expanded(
              flex: 3,
              child: Card(
                elevation: AppConstants.elevationMedium,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppConstants.paddingNormal),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: const BorderRadius.only(
                          topLeft:
                              Radius.circular(AppConstants.borderRadiusLarge),
                          topRight:
                              Radius.circular(AppConstants.borderRadiusLarge),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            AppConstants.iconTableChart,
                            color: colorScheme.onPrimaryContainer,
                            size: AppConstants.iconSizeMedium,
                          ),
                          const SizedBox(width: AppConstants.spacingMedium),
                          Text(
                            '${AppConstants.tokensFoundLabel}: ${_tokens.length}',
                            style: TextStyle(
                              fontSize: AppConstants.fontSizeXLarge,
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                          const Spacer(),
                          if (_tokens.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppConstants.paddingMedium,
                                vertical: AppConstants.borderRadiusSmall,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.primary,
                                borderRadius: BorderRadius.circular(
                                    AppConstants.borderRadiusChip),
                              ),
                              child: Text(
                                '${_tokens.length}',
                                style: const TextStyle(
                                  color: AppConstants.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: _tokens.isEmpty
                          ? const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    AppConstants.iconCodeOff,
                                    size: AppConstants.iconSizeXLarge,
                                    color: AppConstants.greyIcon,
                                  ),
                                  SizedBox(height: AppConstants.spacingNormal),
                                  Text(
                                    AppConstants.noTokensMessage,
                                    style: TextStyle(
                                      color: AppConstants.greyDark,
                                      fontSize: AppConstants.fontSizeLarge,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: AppConstants.spacingSmall),
                                  Text(
                                    AppConstants.noTokensSubMessage,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppConstants.greyDarker,
                                      fontSize: AppConstants.fontSizeMedium,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : LayoutBuilder(
                              builder: (context, constraints) {
                                return SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                      minWidth: constraints.maxWidth,
                                    ),
                                    child: SingleChildScrollView(
                                      child: DataTable(
                                        headingRowColor:
                                            WidgetStateProperty.all(
                                          AppConstants.greyLight,
                                        ),
                                        dataRowMinHeight:
                                            AppConstants.dataRowMinHeight,
                                        dataRowMaxHeight:
                                            AppConstants.dataRowMaxHeight,
                                        columnSpacing:
                                            AppConstants.columnSpacing,
                                        columns: [
                                          DataColumn(
                                            label: SizedBox(
                                              width: constraints.maxWidth *
                                                  AppConstants
                                                      .lexemeColumnWidth,
                                              child: const Text(
                                                AppConstants.lexemeColumn,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: AppConstants
                                                      .fontSizeNormal,
                                                ),
                                              ),
                                            ),
                                          ),
                                          DataColumn(
                                            label: SizedBox(
                                              width: constraints.maxWidth *
                                                  AppConstants
                                                      .categoryColumnWidth,
                                              child: const Text(
                                                AppConstants.categoryColumn,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: AppConstants
                                                      .fontSizeNormal,
                                                ),
                                              ),
                                            ),
                                          ),
                                          DataColumn(
                                            label: SizedBox(
                                              width: constraints.maxWidth *
                                                  AppConstants
                                                      .positionColumnWidth,
                                              child: const Text(
                                                AppConstants.positionColumn,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: AppConstants
                                                      .fontSizeNormal,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                        rows: _tokens
                                            .asMap()
                                            .entries
                                            .map((entry) {
                                          final index = entry.key;
                                          final token = entry.value;
                                          return DataRow(
                                            color: WidgetStateProperty.all(
                                              index % 2 == 0
                                                  ? AppConstants.white
                                                  : AppConstants
                                                      .backgroundColor,
                                            ),
                                            cells: [
                                              DataCell(
                                                SizedBox(
                                                  width: constraints.maxWidth *
                                                      AppConstants
                                                          .lexemeColumnWidth,
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal: AppConstants
                                                          .spacingSmall,
                                                      vertical: AppConstants
                                                          .borderRadiusSmall,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: colorScheme
                                                          .secondaryContainer,
                                                      borderRadius: BorderRadius
                                                          .circular(AppConstants
                                                              .borderRadiusSmall),
                                                    ),
                                                    child: Text(
                                                      token.lexeme,
                                                      style: const TextStyle(
                                                        fontFamily: AppConstants
                                                            .fontFamilyMonospace,
                                                        fontSize: AppConstants
                                                            .fontSizeMedium,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              DataCell(
                                                SizedBox(
                                                  width: constraints.maxWidth *
                                                      AppConstants
                                                          .categoryColumnWidth,
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal: AppConstants
                                                          .spacingSmall,
                                                      vertical: AppConstants
                                                          .borderRadiusSmall,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: CategoryUtils
                                                          .getCategoryColor(
                                                        token.category,
                                                        colorScheme,
                                                      ),
                                                      borderRadius: BorderRadius
                                                          .circular(AppConstants
                                                              .borderRadiusSmall),
                                                    ),
                                                    child: Text(
                                                      token.category,
                                                      style: TextStyle(
                                                        fontSize: AppConstants
                                                            .fontSizeSmall,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: CategoryUtils
                                                            .getCategoryTextColor(
                                                          token.category,
                                                          colorScheme,
                                                        ),
                                                      ),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              DataCell(
                                                SizedBox(
                                                  width: constraints.maxWidth *
                                                      AppConstants
                                                          .positionColumnWidth,
                                                  child: Text(
                                                    '${token.position.line}:${token.position.column}',
                                                    style: const TextStyle(
                                                      fontFamily: AppConstants
                                                          .fontFamilyMonospace,
                                                      fontSize: AppConstants
                                                          .fontSizeMedium,
                                                      color:
                                                          AppConstants.greyDark,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
