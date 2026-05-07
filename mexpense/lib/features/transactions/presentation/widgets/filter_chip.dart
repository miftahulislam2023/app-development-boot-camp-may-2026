import 'package:flutter/material.dart';
import 'package:mexpense/core/theme/app_colors.dart';
import 'package:mexpense/core/theme/app_radius.dart';
import 'package:mexpense/core/theme/app_text_styles.dart';

class FilterChip extends StatelessWidget {
  final String label;
  final String value;
  final String current;
  final VoidCallback onSelected;

  const FilterChip({
    required this.label,
    required this.value,
    required this.current,
    required this.onSelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = current == value;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onSelected,
        borderRadius: AppRadius.md,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryContainer : AppColors.surfaceBright,
            borderRadius: AppRadius.xl,
            border: Border.all(
              color: isSelected ? AppColors.primaryContainer : AppColors.outlineVariant,
            ),
          ),
          child: Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isSelected ? AppColors.onPrimary : AppColors.onBackground,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
