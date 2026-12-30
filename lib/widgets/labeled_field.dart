import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_theme.dart';

class LabeledField extends StatelessWidget {
  const LabeledField({
    super.key,
    required this.label,
    required this.controller,
    this.icon,
    this.obscure = false,
    this.keyboardType,
    this.validator,
    this.maxLines = 1,
    this.hint,
  });

  final String label;
  final TextEditingController controller;
  final IconData? icon;
  final bool obscure;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;
  final int maxLines;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.caption),
        SizedBox(height: 2.1.w),
        TextFormField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          validator: validator == null
              ? null
              : (v) {
                  final r = validator!(v);
                  return r;
                },
          maxLines: obscure ? 1 : maxLines,
          style: TextStyle(color: context.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: icon == null ? null : Icon(icon, size: 15.4.sp),
            filled: true,
            fillColor: context.cardSurface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4.6.w),
              borderSide: BorderSide(color: context.hairline),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4.6.w),
              borderSide: BorderSide(color: context.hairline),
            ),
          ),
        ),
        SizedBox(height: 4.1.w),
      ],
    );
  }
}
