import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/app_theme.dart';

class TextFormFieldWidget extends ConsumerWidget {
  const TextFormFieldWidget({
    super.key,
    required this.prefixIcon,
    this.suffix,
    this.label,
    required this.controller,
    this.validator,
    this.obscureText = false,
  });

  final IconData prefixIcon;
  final FormFieldValidator<String>? validator;
  final Widget? suffix;
  final String? label;
  final bool obscureText;
  final TextEditingController controller;
  @override
  Widget build(BuildContext context, ref) {
    return TextFormField(
      obscureText: obscureText,
      validator: validator,

      style: TextStyle(
        color: ref.watch(themeProvider) == ThemeMode.light
            ? Colors.black87
            : Colors.white,
      ),

      decoration: InputDecoration(
        labelStyle: TextStyle(
          color: ref.watch(themeProvider) == ThemeMode.light
              ? Colors.black87
              : Colors.white,
        ),
        prefixIcon: Icon(
          prefixIcon,
          color: ref.watch(themeProvider) == ThemeMode.light
              ? Colors.black87
              : Colors.white,
        ),
        suffixIcon: suffix,
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
      controller: controller,
    );
  }
}
