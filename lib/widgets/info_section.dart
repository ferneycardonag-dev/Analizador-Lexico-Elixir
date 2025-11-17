import 'package:flutter/material.dart';
import 'package:analizador_lexico_elixir/constants/app_constants.dart';

/// Widget reutilizable para mostrar secciones de información
/// Usado en la pantalla de documentación
class InfoSection extends StatelessWidget {
  final String title;
  final String content;
  final IconData icon;
  final Color color;
  final bool isCode;

  const InfoSection({
    super.key,
    required this.title,
    required this.content,
    required this.icon,
    required this.color,
    this.isCode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: AppConstants.iconSizeSmall),
            const SizedBox(width: AppConstants.spacingSmall),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
                fontSize: AppConstants.fontSizeNormal,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.spacingSmall),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          decoration: BoxDecoration(
            color: AppConstants.greyLight,
            borderRadius:
                BorderRadius.circular(AppConstants.borderRadiusMedium),
            border: Border.all(color: AppConstants.greyMedium),
          ),
          child: Text(
            content,
            style: TextStyle(
              fontFamily: isCode ? AppConstants.fontFamilyMonospace : null,
              fontSize: AppConstants.fontSizeMedium,
              color: AppConstants.greyText,
              height: AppConstants.textHeight,
            ),
          ),
        ),
      ],
    );
  }
}
