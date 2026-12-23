import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitledtest/core/constants/app_strings.dart';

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
        fillColor: Colors.transparent,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue.shade900),
        ),
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.blueGrey),
        filled: true,
        prefixIcon: Icon(icon, color: Colors.black),
        labelText: labelText,
        labelStyle: TextStyle(color: Colors.black),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
