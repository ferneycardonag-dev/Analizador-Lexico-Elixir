import 'package:flutter/material.dart';
import 'package:analizador_lexico_elixir/models/documentation_data.dart';
import 'package:analizador_lexico_elixir/widgets/info_section.dart';
import 'package:analizador_lexico_elixir/utils/category_utils.dart';
import 'package:analizador_lexico_elixir/constants/app_constants.dart';

/// Pantalla de documentación del analizador léxico
class DocumentationScreen extends StatefulWidget {
  const DocumentationScreen({super.key});

  @override
  State<DocumentationScreen> createState() => _DocumentationScreenState();
}

class _DocumentationScreenState extends State<DocumentationScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _selectedCategoryIndex = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> _getFilteredDocumentation() {
    final allDocs = DocumentationRepository.getAllDocumentation();

    // Filtrar por categoría
    List<Map<String, dynamic>> filtered = allDocs;
    if (_selectedCategoryIndex > 0) {
      final category = AppConstants.filterCategories[_selectedCategoryIndex];
      filtered = allDocs.where((doc) {
        if (category == AppConstants.filterNumbers) {
          return doc['category'] == AppConstants.categoryNumberInteger ||
              doc['category'] == AppConstants.categoryNumberDecimal;
        } else if (category == AppConstants.filterIdentifiers) {
          return doc['category'] == AppConstants.categoryIdentifier;
        } else if (category == AppConstants.filterReservedWords) {
          // Incluir palabras reservadas puras y compuestas (que contengan PALABRA_RESERVADA)
          return doc['category'] == AppConstants.categoryReservedWord ||
              doc['category'].toString().contains(AppConstants.categoryReservedWord);
        } else if (category == AppConstants.filterOperators) {
          // Incluir operadores puros y compuestos (que contengan OPERADOR)
          return doc['title'].contains(AppConstants.filterOperator) ||
              doc['category'].toString().contains(AppConstants.categoryOperator);
        } else if (category == AppConstants.filterSymbols) {
          return doc['title'].contains(AppConstants.filterParenthesis) ||
              doc['title'].contains(AppConstants.filterBrace) ||
              doc['title'].contains(AppConstants.filterTerminal) ||
              doc['title'].contains(AppConstants.filterSeparator);
        } else if (category == AppConstants.filterStrings) {
          return doc['category'] == AppConstants.categoryString;
        } else if (category == AppConstants.filterComments) {
          return doc['category'].contains(AppConstants.categoryComment);
        } else if (category == AppConstants.filterErrors) {
          return doc['title'].contains(AppConstants.filterError);
        }
        return true;
      }).toList();
    }

    // Filtrar por búsqueda
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((doc) {
        return doc['title']
                .toLowerCase()
                .contains(_searchQuery.toLowerCase()) ||
            doc['description']
                .toLowerCase()
                .contains(_searchQuery.toLowerCase()) ||
            (doc['examples'] as List).any((ex) => ex
                .toString()
                .toLowerCase()
                .contains(_searchQuery.toLowerCase()));
      }).toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final filteredDocs = _getFilteredDocumentation();

    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        elevation: AppConstants.appBarElevation,
        backgroundColor: colorScheme.primary,
        foregroundColor: AppConstants.white,
        title: const Row(
          children: [
            Icon(AppConstants.iconMenuBook, size: AppConstants.fontSizeTitle),
            SizedBox(width: AppConstants.spacingMedium),
            Text(
              AppConstants.documentationTitle,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: AppConstants.fontSizeXXLarge,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Barra de búsqueda y filtros
          Container(
            padding: const EdgeInsets.all(AppConstants.paddingNormal),
            color: AppConstants.white,
            child: Column(
              children: [
                // Barra de búsqueda
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: AppConstants.searchPlaceholder,
                    prefixIcon: const Icon(AppConstants.iconSearch),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(AppConstants.iconClear),
                            onPressed: () {
                              setState(() {
                                _searchController.clear();
                                _searchQuery = '';
                              });
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(AppConstants.borderRadiusLarge),
                      borderSide: BorderSide(color: colorScheme.primary),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(AppConstants.borderRadiusLarge),
                      borderSide: BorderSide(
                        color: colorScheme.primary,
                        width: AppConstants.borderWidth,
                      ),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
                const SizedBox(height: AppConstants.spacingMedium),
                // Filtros por categoría
                SizedBox(
                  height: AppConstants.filterChipHeight,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: AppConstants.filterCategories.length,
                    itemBuilder: (context, index) {
                      final isSelected = _selectedCategoryIndex == index;
                      return Padding(
                        padding: const EdgeInsets.only(
                            right: AppConstants.spacingSmall),
                        child: FilterChip(
                          label: Text(AppConstants.filterCategories[index]),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _selectedCategoryIndex = index;
                            });
                          },
                          selectedColor: colorScheme.primaryContainer,
                          checkmarkColor: colorScheme.onPrimaryContainer,
                          labelStyle: TextStyle(
                            color: isSelected
                                ? colorScheme.onPrimaryContainer
                                : AppConstants.greyDark,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          // Lista de documentación
          Expanded(
            child: filteredDocs.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          AppConstants.iconSearchOff,
                          size: AppConstants.iconSizeXLarge,
                          color: AppConstants.greyIcon,
                        ),
                        SizedBox(height: AppConstants.spacingNormal),
                        Text(
                          AppConstants.noResultsMessage,
                          style: TextStyle(
                            color: AppConstants.greyDark,
                            fontSize: AppConstants.fontSizeLarge,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: AppConstants.spacingSmall),
                        Text(
                          AppConstants.tryOtherTermsMessage,
                          style: TextStyle(
                            color: AppConstants.greyDarker,
                            fontSize: AppConstants.fontSizeMedium,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(AppConstants.paddingNormal),
                    itemCount: filteredDocs.length,
                    itemBuilder: (context, index) {
                      final doc = filteredDocs[index];
                      return Card(
                        margin: const EdgeInsets.only(
                            bottom: AppConstants.spacingNormal),
                        elevation: AppConstants.elevationSmall,
                        child: ExpansionTile(
                          leading: Icon(
                            CategoryUtils.getCategoryIcon(doc['category']),
                            color: colorScheme.primary,
                          ),
                          title: Text(
                            doc['title'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: AppConstants.fontSizeLarge,
                            ),
                          ),
                          subtitle: Text(
                            doc['description'],
                            style: const TextStyle(
                              color: AppConstants.greyDark,
                              fontSize: AppConstants.fontSizeMedium,
                            ),
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(
                                  AppConstants.paddingNormal),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Expresión regular
                                  InfoSection(
                                    title: AppConstants.regexSectionTitle,
                                    content: doc['regex'],
                                    icon: AppConstants.iconFunctions,
                                    color: AppConstants.regexSectionColor,
                                    isCode: true,
                                  ),
                                  const SizedBox(
                                      height: AppConstants.spacingNormal),
                                  // Ejemplos
                                  InfoSection(
                                    title: AppConstants.examplesSectionTitle,
                                    content: doc['examples'].join(', '),
                                    icon: AppConstants.iconCode,
                                    color: AppConstants.examplesSectionColor,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
