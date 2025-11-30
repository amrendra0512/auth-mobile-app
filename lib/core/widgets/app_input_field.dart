import 'package:flutter/material.dart';
import '../constants/color_constants.dart';

class AppInputField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final bool isPassword;
  final bool isMobile;
  final bool? obscureText; // NEW 👈
  final VoidCallback? onToggleObscure; // NEW 👈
  final FormFieldValidator<String>? validator;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;

  const AppInputField({
    super.key,
    required this.label,
    this.hint,
    required this.controller,
    this.keyboardType,
    this.validator,
    this.focusNode,
    this.nextFocus,
    this.isPassword = false,
    this.isMobile = false,
    this.obscureText, // NEW
    this.onToggleObscure, // NEW
  });

  @override
  Widget build(BuildContext context) {
    final bool isObscured = isPassword ? (obscureText ?? true) : false;

    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType:
          keyboardType ?? (isMobile ? TextInputType.phone : TextInputType.text),
      obscureText: isObscured,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onFieldSubmitted: (_) {
        if (validator != null) {
          final error = validator!(controller.text);
          if (error != null) {
            focusNode?.requestFocus();
            return;
          }
        }
        if (nextFocus != null) {
          FocusScope.of(context).requestFocus(nextFocus);
        } else {
          FocusScope.of(context).unfocus();
        }
      },
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: AppColors.inputBackground,
        suffixIcon: isPassword // 👈 NEW eye button
            ? IconButton(
                onPressed: onToggleObscure,
                icon: Icon(
                  isObscured ? Icons.visibility_off : Icons.visibility,
                  color: AppColors.textSecondary,
                ),
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.outlineGrey),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide:
              const BorderSide(color: AppColors.primaryBlue, width: 1.6),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
