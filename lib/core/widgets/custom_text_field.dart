import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitledtest/core/constants/app_strings.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.textEditingController,
    required this.hintText,
    required this.labelText,
    required this.icon,
    this.textInputType,
    this.maxLines,
    this.maxLength,
    this.readOnly = false,
    this.onTap,
    this.isRequired = false,
  });

  final TextEditingController textEditingController;
  final String hintText;
  final String labelText;
  final IconData icon;
  final TextInputType? textInputType;
  final int? maxLines;
  final int? maxLength;
  final bool readOnly;
  final VoidCallback? onTap;
  final bool isRequired;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (value) {
        if (isRequired && (value?.trim().isEmpty ?? true)) {
          return AppStrings.requiredField;
        }
        return null;
      },
      maxLength: maxLength,
      maxLines: maxLines ?? 1,
      controller: textEditingController,
      keyboardType: textInputType,
      readOnly: readOnly,
      onTap: onTap,
      decoration: InputDecoration(
        fillColor: AppColors.transparent,

        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.grey),
        ),

        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.focusedBorder),
        ),

        hintText: hintText,

        hintStyle: const TextStyle(color: AppColors.hint),

        filled: true,

        prefixIcon: Icon(icon, color: AppColors.black),

        labelText: labelText,

        labelStyle: const TextStyle(color: AppColors.black),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        ),
      ),
    );
  }
}
